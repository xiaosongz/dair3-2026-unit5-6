"""Template Python loader for upstream data joining.

Use Python (not R) when:
  - The upstream source is a large parquet partition tree (pyarrow > arrow R).
  - Joins involve multi-key fuzzy matching or string normalization.
  - You need a tool from the broader Python ecosystem (e.g. duckdb, polars).

Convention: each loader is a single module with one or two top-level
functions, fully type-hinted with keyword-only arguments at the boundary.
Every module ends with an `if __name__ == "__main__"` smoke check that
prints a sanity table.
"""
from __future__ import annotations

from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
DERIVED = ROOT / "data" / "derived"


def load_cases(*, path: Path | None = None) -> pd.DataFrame:
    """Read the derived case-level parquet, return a clean dataframe.

    Args:
        path: Override the default derived path. Defaults to
            ``data/derived/cases.parquet`` relative to repo root.

    Returns:
        DataFrame with one row per case.
    """
    path = path or (DERIVED / "cases.parquet")
    df = pd.read_parquet(path)
    return df


def attach_example_flag(df: pd.DataFrame, *, code_col: str = "code") -> pd.DataFrame:
    """Template join-then-flag pattern.

    Replace with the project's actual derivation. Demonstrates the
    keyword-only argument + copy-then-mutate idiom we want everywhere.
    """
    out = df.copy()
    out["example_flag"] = out[code_col].notna()
    return out


if __name__ == "__main__":
    df = load_cases()
    df = attach_example_flag(df)
    print(f"rows: {len(df):,}")
    print(df.head().to_string())
