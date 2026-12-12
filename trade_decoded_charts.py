"""Trade Decoded, Edition 1: chart generator (Python / matplotlib).

Run:  python trade_decoded_charts.py
Output: six PNG files in ./charts/

Data: Ministry of Commerce & Industry (FY 2025-26, provisional) and DGCI&S.
Values marked "computed" are derived from those totals.
"""
import os
import matplotlib.pyplot as plt

OUT = "charts"
os.makedirs(OUT, exist_ok=True)

# Palette
NAVY, TEAL, GOLD, ROSE, SKY = "#1F3A5F", "#0E7C86", "#E3A008", "#C2415D", "#7FB7D9"
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False,
                     "axes.titleweight": "bold", "axes.titlesize": 13})

# ---------------- Data (US$ billion) ----------------
fy25 = {"gx": 437.70, "gm": 721.20, "sx": 387.55, "sm": 198.72}
fy26 = {"gx": 441.78, "gm": 774.98, "sx": 418.31, "sm": 204.42}
crude, gold = 174.0, 71.97                                  # FY26 imports
dest = {"USA": 19.66, "UAE": 6.14, "Singapore": 5.02, "China": 4.31}  # Apr-Jun 2026, % share
months = ["Apr 25", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
          "Jan 26", "Feb", "Mar", "Apr", "May", "Jun"]
monthly = [38.28, 38.30, 34.98, 37.02, 34.77, 36.13, 34.11, 37.90, 38.28,
           36.48, 36.61, 38.92, 43.72, 45.19, 40.41]       # goods exports

def save(fig, name, source):
    fig.text(0.01, 0.01, source, fontsize=8, color="#5A6B80")
    fig.tight_layout(rect=(0, 0.04, 1, 1))
    fig.savefig(f"{OUT}/{name}.png", dpi=200)
    plt.close(fig)

# Chart 1: grouped bars, FY25 vs FY26
labels = ["Goods exports", "Goods imports", "Services exports", "Services imports"]
keys = ["gx", "gm", "sx", "sm"]
fig, ax = plt.subplots(figsize=(8, 4.5))
x = range(4)
b1 = ax.bar([i - 0.2 for i in x], [fy25[k] for k in keys], 0.4, label="FY25", color=SKY)
b2 = ax.bar([i + 0.2 for i in x], [fy26[k] for k in keys], 0.4, label="FY26", color=TEAL)
ax.bar_label(b1, fmt="%.0f", fontsize=9); ax.bar_label(b2, fmt="%.0f", fontsize=9)
ax.set_xticks(list(x)); ax.set_xticklabels(labels); ax.set_ylabel("US$ billion")
ax.set_title("Trade by type, FY25 vs FY26"); ax.legend(frameon=False)
save(fig, "chart1_trade_by_type", "Source: Ministry of Commerce & Industry (provisional)")

# Chart 2: pie, export composition
fig, ax = plt.subplots(figsize=(6, 5))
vals = [fy26["gx"], fy26["sx"]]
ax.pie(vals, labels=["Goods", "Services"], colors=[NAVY, GOLD], autopct="%1.1f%%",
       startangle=90, wedgeprops={"edgecolor": "white", "linewidth": 2}, textprops={"fontsize": 12})
ax.set_title("Share of total exports, FY26 ($860bn)")
save(fig, "chart2_export_mix", "Source: Ministry of Commerce & Industry; shares computed")

# Chart 3: balances
fig, ax = plt.subplots(figsize=(8, 4.5))
bal = lambda d: [d["gx"] - d["gm"], d["sx"] - d["sm"],
                 (d["gx"] - d["gm"]) + (d["sx"] - d["sm"])]
cats = ["Goods balance", "Services balance", "Net balance"]
v25, v26 = bal(fy25), bal(fy26)
b1 = ax.bar([i - 0.2 for i in range(3)], v25, 0.4, label="FY25", color=SKY)
b2 = ax.bar([i + 0.2 for i in range(3)], v26, 0.4, label="FY26", color=ROSE)
ax.bar_label(b1, fmt="%.0f", fontsize=9); ax.bar_label(b2, fmt="%.0f", fontsize=9)
ax.axhline(0, color="#12263F", linewidth=0.8)
ax.set_xticks(range(3)); ax.set_xticklabels(cats); ax.set_ylabel("US$ billion")
ax.set_title("Goods deficit vs services surplus"); ax.legend(frameon=False)
save(fig, "chart3_balances", "Source: Ministry of Commerce & Industry; balances computed")

# Chart 4: pie, import basket
fig, ax = plt.subplots(figsize=(6.5, 5))
rest = fy26["gm"] - crude - gold
ax.pie([crude, gold, rest], colors=[NAVY, GOLD, SKY], startangle=90, autopct="%1.1f%%",
       wedgeprops={"edgecolor": "white", "linewidth": 2}, textprops={"fontsize": 11})
ax.legend([f"Crude oil (${crude:.0f}bn)", f"Gold (${gold:.0f}bn)", f"Everything else (${rest:.0f}bn)"],
          loc="lower center", bbox_to_anchor=(0.5, -0.12), ncol=1, frameon=False)
ax.set_title("Goods imports by category, FY26 ($775bn)")
save(fig, "chart4_import_basket", "Source: Ministry of Commerce & Industry; 'everything else' computed")

# Chart 5: pie, destinations
fig, ax = plt.subplots(figsize=(6.5, 5))
names = list(dest) + ["Others"]
shares = list(dest.values()) + [100 - sum(dest.values())]
ax.pie(shares, labels=names, colors=[NAVY, TEAL, GOLD, ROSE, SKY], startangle=90, autopct="%1.1f%%",
       wedgeprops={"edgecolor": "white", "linewidth": 2}, textprops={"fontsize": 11})
ax.set_title("Goods exports by destination, Apr-Jun 2026")
save(fig, "chart5_destinations", "Source: DGCI&S quick estimates (provisional); 'Others' computed")

# Chart 6: monthly line
fig, ax = plt.subplots(figsize=(8, 4.5))
ax.plot(months, monthly, color=TEAL, marker="o", linewidth=2.2)
ax.axvspan(11.5, 14.5, color=GOLD, alpha=0.15)
ax.text(13, 31, "Provisional", ha="center", fontsize=9, color="#5A6B80")
ax.set_ylim(30, 48); ax.set_ylabel("US$ billion")
ax.set_title("Monthly goods exports, Apr 2025 to Jun 2026")
plt.setp(ax.get_xticklabels(), rotation=45)
save(fig, "chart6_monthly_exports", "Source: DGCI&S")

print("Saved 6 charts to", os.path.abspath(OUT))
