import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# ---------------------------
# 1. Read the data
# ---------------------------
df = pd.read_csv("counts.tsv", sep="\t")

# Melt to long format
df_long = df.melt(
    id_vars="Tissue",
    value_vars=["Expressed", "Unique"],
    var_name="Category",
    value_name="Count"
)

# ---------------------------
# 2. Plot (side-by-side bars)
# ---------------------------
plt.figure(figsize=(12, 7))
# sns.set(style="whitegrid", context="talk")

ax = sns.barplot(
    data=df_long,
    x="Tissue", y="Count", hue="Category",
    palette={"Expressed": "#1f78b4", "Unique": "#33a02c"}
)

# ---------------------------
# 3. Add annotations (labels on bars)
# ---------------------------
for p in ax.patches:
    height = p.get_height()
    ax.annotate(
        f"{int(height)}",                        # label text
        (p.get_x() + p.get_width() / 2., height),   # bar center
        ha="center", va="bottom",
        fontsize=6,
        xytext=(0, 3), textcoords="offset points"    # small upward shift
    )

# Style adjustments
plt.xticks(rotation=45, ha="right")
plt.xlabel("Tissue", fontsize=14, fontweight="bold")
plt.ylabel("Number of Genes", fontsize=14, fontweight="bold")
plt.legend(title="", fontsize=12, loc="upper right")
sns.despine()

# ---------------------------
# 4. Save outputs (PNG, TIFF, PDF)
# ---------------------------
plt.tight_layout()
for ext in ["png", "tiff", "pdf"]:
    plt.savefig(f"Counts_Tissues.{ext}", dpi=300)

plt.close()
print("Plots saved: Counts_Tissues.png, .tiff, .pdf (300 dpi)")

