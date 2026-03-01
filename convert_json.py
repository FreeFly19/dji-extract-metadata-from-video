import argparse
import json

parser = argparse.ArgumentParser()
parser.add_argument('input', type=str)
parser.add_argument('output', type=str)
args = parser.parse_args()

with open(args.input) as f:
    data = json.load(f)

data_by_document_id = {}

for key, val in data[0].items():
    if key.startswith("Doc"):
        doc_id = key.split(":")[0][3:]
        param_name = key.split(":")[1]
        data_by_document_id.setdefault(doc_id, {})
        data_by_document_id[doc_id][param_name] = val

with open(args.output, 'w') as f:
    json.dump(data_by_document_id, f, indent=4)
