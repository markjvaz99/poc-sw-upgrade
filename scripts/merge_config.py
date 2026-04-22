import yaml
import os

# Get the directory where this script is located
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

# Build correct paths
client_path = os.path.join(BASE_DIR, "../input/client_old.yaml")
default_path = os.path.join(BASE_DIR, "../input/defaults_new.yaml")
output_path = os.path.join(BASE_DIR, "../output/merged.yaml")

with open(client_path) as f:
    old = yaml.safe_load(f)

with open(default_path) as f:
    new = yaml.safe_load(f)

def merge(old, new):
    if isinstance(old, dict) and isinstance(new, dict):
        merged = {}
        for key in new:
            if key in old:
                merged[key] = merge(old[key], new[key])
            else:
                merged[key] = new[key]
        return merged
    else:
        return old

merged = merge(old, new)

with open(output_path, "w") as f:
    yaml.dump(merged, f)

print("Config merged successfully")
