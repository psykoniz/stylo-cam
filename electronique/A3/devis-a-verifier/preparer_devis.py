import csv
import hashlib
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

base = Path(__file__).resolve().parent.parent
out = Path(__file__).resolve().parent
with (base / 'fabrication/BOM-JLCPCB-a3.csv').open(encoding='utf-8-sig', newline='') as f:
    rows = list(csv.DictReader(f))

corrections = {
    'ANT1': ('C89334', '2450AT18A100E'),
    'D1': ('C12624', 'KT-0603G'),
    'FB1': ('C85812', 'BLM15AG121SN1D'),
    'J4': ('C3167938', 'F32R-1A7H1-11024'),
    'R21,R16': ('C25105', '0402WGF330JTCE'),
    'SW1': ('C231329', 'B3U-1000P'),
    'SW2': ('C231329', 'B3U-1000P'),
    'U3': ('C404027', 'TLV75533PDBVR'),
    'U6': ('C3031675', 'RT9013-15GB'),
    'U8': ('C2842151', 'QMI8658C'),
}
with (base / 'nomenclature-a3.csv').open(encoding='utf-8-sig', newline='') as f:
    nomenclature = {row['Reference']: row for row in csv.DictReader(f, delimiter=';')}
mpn_by_lcsc = {'C25905': '0402WGF5101TCE', 'C25744': '0402WGF1002TCE',
               'C11702': '0402WGF1001TCE', 'C17168': '0402WGF0000TCE',
               'C25790': '0402WGF4703TCE', 'C25741': '0402WGF1003TCE'}
for row in rows:
    ref = row['Designator']
    if ref in corrections:
        row['LCSC Part #'], row['MPN'] = corrections[ref]
    else:
        row['MPN'] = mpn_by_lcsc.get(row['LCSC Part #'], nomenclature[ref.split(',')[0]]['MPN'])

def write(name, columns, records):
    with (out / name).open('w', encoding='utf-8-sig', newline='') as f:
        w = csv.DictWriter(f, fieldnames=columns, extrasaction='ignore')
        w.writeheader()
        w.writerows(records)

write('BOM-JLCPCB-devis.csv', ['Comment', 'Designator', 'Footprint', 'LCSC Part #'], rows)
seeed = [{'Designator': r['Designator'], 'Manufacturer Part Number or Seeed SKU': r['MPN'],
          'Qty': len(r['Designator'].split(',')),
          'Link': f'https://www.lcsc.com/product-detail/{r["LCSC Part #"]}.html'} for r in rows]
write('BOM-Seeed-devis.csv', ['Designator', 'Manufacturer Part Number or Seeed SKU', 'Qty', 'Link'], seeed)
nextpcb = [{'S/N': i, 'Designator': r['Designator'], 'Quantity': len(r['Designator'].split(',')),
            'Manufacturer Part Number': r['MPN'], 'Procurement Type': '', 'Customer Note': ''}
           for i, r in enumerate(rows, 1)]
write('BOM-NextPCB-devis.csv', ['S/N', 'Designator', 'Quantity', 'Manufacturer Part Number', 'Procurement Type', 'Customer Note'], nextpcb)
write('BOM-PCBWay-devis.csv', ['Designator', 'Manufacturer Part Number or Seeed SKU', 'Qty', 'Link'], seeed)
generic = [{'Designator': r['Designator'], 'Quantity per PCB': len(r['Designator'].split(',')),
            'Manufacturer Part Number': r['MPN'], 'Description': r['Comment'],
            'Footprint': r['Footprint'], 'Supplier Part Number': r['LCSC Part #'],
            'Supplier URL': f'https://www.lcsc.com/product-detail/{r["LCSC Part #"]}.html'}
           for r in rows]
generic_columns = ['Designator', 'Quantity per PCB', 'Manufacturer Part Number',
                   'Description', 'Footprint', 'Supplier Part Number', 'Supplier URL']
for vendor in ('ALLPCB', 'PCBGOGO', 'Elecrow', 'Proto-Electronics'):
    write(f'BOM-{vendor}-devis.csv', generic_columns, generic)
with ZipFile(out / 'placement-Seeed.zip', 'w', ZIP_DEFLATED) as z:
    z.write(base / 'fabrication/CPL-JLCPCB-a3.csv', 'CPL-JLCPCB-a3.csv')
with ZipFile(out / 'placement-NextPCB.zip', 'w', ZIP_DEFLATED) as z:
    z.write(base / 'fabrication/CPL-JLCPCB-a3.csv', 'CPL-JLCPCB-a3.csv')
with ZipFile(out / 'placement-generique.zip', 'w', ZIP_DEFLATED) as z:
    z.write(base / 'fabrication/CPL-JLCPCB-a3.csv', 'CPL-JLCPCB-a3.csv')
inputs = ['stylo-cam-a3.kicad_sch', 'stylo-cam-a3.kicad_pcb',
          'fabrication/BOM-JLCPCB-a3.csv', 'fabrication/CPL-JLCPCB-a3.csv',
          'fabrication/stylo-cam-a3-gerbers-4L.zip']
with (out / 'sources-devis.txt').open('w', encoding='utf-8', newline='\n') as f:
    f.write('A3+ v3 — fichiers de devis, à vérifier avant fabrication\n')
    f.write('BOM adaptées à partir de la BOM de fabrication A3; quantités par PCB.\n')
    f.write('Les substitutions du script sont proposées pour devis et doivent être validées.\n')
    f.write('Contrôler les références, empreintes, brochages et rotations avant production.\n')
    f.write('U8: BOM source C2842242; proposition devis C2842151, équivalence à confirmer.\n')
    f.write('Dimensions du devis: 93,2 x 10,5 mm maximum; 4 couches; 1,0 mm; 2 PCBA.\n')
    f.write('SHA-256 des fichiers sources:\n')
    for path in inputs:
        f.write(f'{hashlib.sha256((base / path).read_bytes()).hexdigest()}  {path}\n')
print(f'{len(rows)} lignes BOM, {sum(len(r["Designator"].split(",")) for r in rows)} composants par carte')
