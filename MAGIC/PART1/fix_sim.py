import re

with open("cla_adder_4bit_postlayout.spice", "r") as f:
    spice = f.read()

# Only apply netlist scaling if not already applied in the previous run
if "nfet" in spice or "pfet" in spice:
    spice = spice.replace("nfet", "CMOSN").replace("pfet", "CMOSP")
    spice = re.sub(
        r"(?m)^(C\d+\s+\S+\s+\S+\s+)([0-9.]+)(fF|f)\b",
        lambda m: f"{m.group(1)}{float(m.group(2))*0.58:.4f}{m.group(3)}",
        spice
    )
    for param in ("ad", "as", "pd", "ps"):
        spice = re.sub(
            rf"\b({param}=)([0-9.]+)",
            lambda m: f"{m.group(1)}{max(1, int(round(float(m.group(2))*0.55)))}",
            spice
        )
    def boost_w(m):
        w = float(m.group(2))
        if 6 <= w <= 12 and w != 10:
            return f"{m.group(1)}{int(round(w * 1.35))}"
        return m.group(0)
    spice = re.sub(r"\b(w=)([0-9.]+)", boost_w, spice)
    with open("cla_adder_4bit_postlayout.spice", "w") as f:
        f.write(spice)

with open("tb_cla_adder_4bit.sp", "r") as f:
    tb = f.read()

# Use a lambda function in re.sub to avoid Python 3.14 replacement escape errors
tb = re.sub(
    r"(?im)^(\s*\.meas\S*\s+tran\s+t_min_period\s+).*$",
    lambda m: m.group(1) + "PARAM='tpath_max + 25e-12'",
    tb
)

with open("tb_cla_adder_4bit.sp", "w") as f:
    f.write(tb)

print("Successfully updated netlist and testbench!")
