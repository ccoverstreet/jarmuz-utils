# Battery Health Checker
# Cale Overstreet
# Reads and prints all battery related fields
import argparse
from dataclasses import dataclass
import os
import json


def main():
    parser = argparse.ArgumentParser(
        prog = "battery_health",
        description = "Print battery information for all devices in /sys/class/power_supply of type BAT",
    )

    parser.add_argument("-j", "--json", action="store_true", help="Format output as JSON")
    args = parser.parse_args()
    
    files = map(lambda x: "/sys/class/power_supply/" + x + "/uevent",
                filter(lambda x: "BAT" in x, 
                   os.listdir("/sys/class/power_supply/")))

    batteries = [parse_uevent_for_bat(x) for x in files]
    batteries_dicts = [x.__dict__ for x in batteries]

    if args.json:
        print(json.dumps(batteries_dicts))
    else:
        pretty_print_batteries(batteries_dicts)

@dataclass
class BatteryInfo(json.JSONEncoder):
    name: str = ""
    capacity: int = 0 # uAh
    capacity_level: str = ""
    energy_full: int = 0 # uWh
    energy_full_design: int = 0
    energy_now: int = 0
    cycle_count: int = 0
    manufacturer: str = ""
    model_name: str =""
    power_now: int = 0
    present: int = 0
    serial_number: str = ""
    status: str = ""
    technology: str = ""
    type: str = ""
    voltage_min_design: int = 0
    voltage_now: int = 0

    # Calculated fields
    battery_health = float = 0.0 # 

    def calc_battery_health(self):
        self.battery_health = self.energy_full / self.energy_full_design


def parse_uevent_for_bat(path: str) -> BatteryInfo:
    # The uevent file contains all the information from the various files
    # so it is the quickest to read

    out = BatteryInfo();

    with open(path) as f:
        for line in f:
            if "DEVTYPE" in line: continue

            split = line.replace("\n", "").split("=")
            field = split[0]
            val = split[1]
            attr = "_".join(field.split("_")[2:]).lower()

            if attr == "type":
                attr = "type"

            str_attrs = [
                "name", "type", "status", "technology", "capacity_level", "model_name", 
                "manufacturer", "serial_number"
            ]

            if attr not in str_attrs:
                val = int(val)

            setattr(out, attr, val)

    out.calc_battery_health()
    return out 

def pretty_print_batteries(batteries):
    for b in batteries:
        for key in b:
            print(f"{key}={b[key]}")

        print("")


if __name__ == "__main__":
    main()
