import Mathlib

open scoped BigOperators ComplexOrder
open MeasureTheory

abbrev ADCloningQubitIndex := Fin 2 × Fin 2
abbrev ADCloningIndex (N : ℕ) := Fin N → ADCloningQubitIndex
abbrev ADCloningQubitMatrix := Matrix ADCloningQubitIndex ADCloningQubitIndex ℂ
abbrev ADCloningMatrix (N : ℕ) := Matrix (ADCloningIndex N) (ADCloningIndex N) ℂ

/-- The unnormalized qubit Choi matrix in reference-first coordinates. -/
noncomputable def adCloningChoi (γ : ℝ) : ADCloningQubitMatrix :=
  let A : Fin 2 → Matrix (Fin 2) (Fin 2) ℂ :=
    ![!![1, 0; 0, (Real.sqrt (1 - γ) : ℂ)], !![0, (Real.sqrt γ : ℂ); 0, 0]]
  fun x y => ∑ k, A k x.2 x.1 * star (A k y.2 y.1)

/-- A product of Choi matrices for independently chosen query slots. -/
noncomputable def adCloningChoiProduct (N : ℕ) (C : Fin N → ADCloningQubitMatrix) :
    ADCloningMatrix N :=
  fun x y => ∏ i : Fin N, C i (x i) (y i)

noncomputable def adCloningChoiPower (N : ℕ) (γ : ℝ) : ADCloningMatrix N :=
  adCloningChoiProduct N (fun _ => adCloningChoi γ)

def adCloningIsQubitChannelChoi (C : ADCloningQubitMatrix) : Prop :=
  C.PosSemidef ∧ ∀ r r' : Fin 2,
    ∑ o : Fin 2, C (r, o) (r', o) = if r = r' then 1 else 0

/-- A global channel Choi matrix has the identity reference marginal. -/
def adCloningIsChannelChoi {N : ℕ} (K : ADCloningMatrix N) : Prop :=
  K.PosSemidef ∧ ∀ r r' : Fin N → Fin 2,
    ∑ o : Fin N → Fin 2, K (fun i => (r i, o i)) (fun i => (r' i, o i)) =
      if r = r' then 1 else 0

/-- A general channel tester on a measurable outcome space.
    Its law on each independently chosen tuple of channels is determined by the effects. -/
structure ADCloningTester (N : ℕ) (Ω : Type) [MeasurableSpace Ω] where
  effect : Set Ω → ADCloningMatrix N
  effect_empty : effect ∅ = 0
  effect_positive : ∀ S : Set Ω, MeasurableSet S → (effect S).PosSemidef
  effect_countably_additive : ∀ events : ℕ → Set Ω,
    (∀ n, MeasurableSet (events n)) →
    Pairwise (fun i j => Disjoint (events i) (events j)) →
    ∀ x y : ADCloningIndex N,
      HasSum (fun n => effect (events n) x y) (effect (⋃ n, events n) x y)
  law : (Fin N → ADCloningQubitMatrix) → Measure Ω
  law_probability : ∀ C : Fin N → ADCloningQubitMatrix,
    (∀ i, adCloningIsQubitChannelChoi (C i)) → IsProbabilityMeasure (law C)
  law_trace : ∀ C : Fin N → ADCloningQubitMatrix,
    (∀ i, adCloningIsQubitChannelChoi (C i)) →
    ∀ S : Set Ω, MeasurableSet S →
      ((law C S).toReal : ℂ) = Matrix.trace (effect S * adCloningChoiProduct N C)

/-- At equal positive query and output counts, no measure-and-prepare process
    implements the N-fold amplitude-damping channel for every damping parameter. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 1 ≤ N →
    ¬ ∃ (Ω : Type) (m : MeasurableSpace Ω),
      letI : MeasurableSpace Ω := m
      ∃ (tester : ADCloningTester N Ω) (prepare : Ω → ADCloningMatrix N),
        (∀ x y : ADCloningIndex N, Measurable (fun ω => prepare ω x y)) ∧
        (∀ ω, adCloningIsChannelChoi (N := N) (prepare ω)) ∧
        ∀ γ ∈ Set.Icc (0 : ℝ) 1,
          ∀ x y : ADCloningIndex N,
            let μ := tester.law (fun _ => adCloningChoi γ)
            Integrable (fun ω => prepare ω x y) μ ∧
              (∫ ω, prepare ω x y ∂μ) = adCloningChoiPower N γ x y
