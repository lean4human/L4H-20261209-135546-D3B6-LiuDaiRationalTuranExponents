import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Logic.Equiv.Fintype

open Finset

/-- A simple hypergraph on the entire carrier is represented by a finite set of edges. -/
def LiuDaiRationalTuranExponents.Uniform {V : Type*} (k : ℕ) (E : Finset (Finset V)) : Prop :=
  ∀ e ∈ E, e.card = k

/-- A non-induced copy preserves edges and is injective on the whole vertex type. -/
def LiuDaiRationalTuranExponents.Copy {V W : Type*} [DecidableEq W] (F : Finset (Finset V))
    (H : Finset (Finset W)) : Prop :=
  ∃ f : V ↪ W, ∀ e ∈ F, e.image f ∈ H

/-- Maximum edge count of a free uniform host, with value zero for an empty family. -/
noncomputable def LiuDaiRationalTuranExponents.extremal {m : ℕ} (k n : ℕ) (F : Finset (Finset (Fin m))) : ℕ := by
  classical
  exact (univ.filter (fun H : Finset (Finset (Fin n)) =>
    LiuDaiRationalTuranExponents.Uniform k H ∧ ¬LiuDaiRationalTuranExponents.Copy F H)).sup card

/-- Eventual two-sided bounds with positive real constants. -/
def LiuDaiRationalTuranExponents.ThetaAt {m : ℕ} (k : ℕ) (r : ℚ) (F : Finset (Finset (Fin m))) : Prop :=
  ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ N : ℕ, ∀ n ≥ N,
    c * (n : ℝ) ^ (((k : ℚ) - r : ℚ) : ℝ) ≤ (LiuDaiRationalTuranExponents.extremal k n F : ℝ) ∧
      (LiuDaiRationalTuranExponents.extremal k n F : ℝ) ≤ C * (n : ℝ) ^ (((k : ℚ) - r : ℚ) : ℝ)

/-- Liu–Dai Conjecture 5.1, with finite vertex sets relabelled as Fin m. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∀ r : ℚ, 1 ≤ r → r ≤ (k : ℚ) / 2 →
    ∃ m : ℕ, ∃ F : Finset (Finset (Fin m)), LiuDaiRationalTuranExponents.Uniform k F ∧ LiuDaiRationalTuranExponents.ThetaAt k r F
