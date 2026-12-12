import Mathlib

def wishpool_target_prop : Prop :=
  ∀ p r : ℝ, 0 < p → p < 1 → 0 < r → r < 1 →
    letI : MeasurableSpace Bool := ⊤
    let cylinder (sites : Finset ℤ) (pattern : ℤ → Bool) : Set (ℤ → Bool) :=
      {x | ∀ i ∈ sites, x i = pattern i}
    let bitProbability (x : ℤ → Bool) (i : ℤ) (bit : Bool) : ℝ :=
      if x (i - 1) = x (i + 1) then
        if bit = x (i - 1) then r else 1 - r
      else
        if bit = x i then p else 1 - p
    let Law := MeasureTheory.Measure (ℤ → Bool)
    ∃ transition : (ℤ → Bool) → Law,
      (∀ x, transition x Set.univ = 1) ∧
      (∀ s : Set (ℤ → Bool), MeasurableSet s →
        Measurable (fun x => transition x s)) ∧
      (∀ (x : ℤ → Bool) (sites : Finset ℤ) (pattern : ℤ → Bool),
        transition x (cylinder sites pattern) =
          Finset.prod sites (fun i => ENNReal.ofReal (bitProbability x i (pattern i)))) ∧
      (let nextLaw (μ : Law) : Law := MeasureTheory.Measure.bind μ transition
       let lawAt (μ : Law) (n : ℕ) : Law :=
         Nat.rec (motive := fun _ => Law) μ (fun _ current => nextLaw current) n
       ∃ π : Law,
         π Set.univ = 1 ∧
         nextLaw π = π ∧
         (∀ ν : Law, ν Set.univ = 1 → nextLaw ν = ν → ν = π) ∧
         ∀ (μ : Law), μ Set.univ = 1 →
           ∀ (sites : Finset ℤ) (pattern : ℤ → Bool),
             Filter.Tendsto
               (fun n : ℕ =>
                 ((lawAt μ n) (cylinder sites pattern)).toReal)
               Filter.atTop (nhds (π (cylinder sites pattern)).toReal))
