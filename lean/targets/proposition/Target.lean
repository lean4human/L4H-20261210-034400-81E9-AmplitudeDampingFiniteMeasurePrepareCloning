import Mathlib

open scoped BigOperators ComplexOrder

/-- The unnormalized qubit Choi matrix in reference-first coordinates. -/
noncomputable def adCloningChoi (γ : ℝ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  let A : Fin 2 → Matrix (Fin 2) (Fin 2) ℂ :=
    ![!![1, 0; 0, (Real.sqrt (1 - γ) : ℂ)], !![0, (Real.sqrt γ : ℂ); 0, 0]]
  fun x y => ∑ k, A k x.2 x.1 * star (A k y.2 y.1)

/-- The tensor power in sitewise reference and output coordinates. -/
noncomputable def adCloningChoiPower (N : ℕ) (γ : ℝ) :
    Matrix (Fin N → Fin 2 × Fin 2) (Fin N → Fin 2 × Fin 2) ℂ :=
  fun x y => ∏ i : Fin N, adCloningChoi γ (x i) (y i)

/-- A global preparation has a positive semidefinite Choi matrix with identity reference marginal. -/
def adCloningIsChannelChoi {N : ℕ}
    (K : Matrix (Fin N → Fin 2 × Fin 2) (Fin N → Fin 2 × Fin 2) ℂ) : Prop :=
  K.PosSemidef ∧ ∀ r r' : Fin N → Fin 2,
    ∑ o : Fin N → Fin 2, K (fun i => (r i, o i)) (fun i => (r' i, o i)) =
      if r = r' then 1 else 0

/-- The finite-outcome trace-pairing case with equal query and output counts. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 1 ≤ N →
    ¬ ∃ (L : ℕ) (T K : Fin L → Matrix (Fin N → Fin 2 × Fin 2) (Fin N → Fin 2 × Fin 2) ℂ),
      (∀ ℓ, adCloningIsChannelChoi (K ℓ)) ∧
      ∀ γ ∈ Set.Icc (0 : ℝ) 1,
        let J := adCloningChoiPower N γ
        let p : Fin L → ℂ := fun ℓ => Matrix.trace (T ℓ * J)
        (∀ ℓ, 0 ≤ p ℓ) ∧
        (∑ ℓ, p ℓ) = 1 ∧
        (∑ ℓ, p ℓ • K ℓ) = J
