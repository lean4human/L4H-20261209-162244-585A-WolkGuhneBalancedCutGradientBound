-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumBounds.WidthGradientBalancedCutRefutation

open D5.S3.QuantumBounds
open D5.S3.Quantum.Entanglement
open D5.S3.Quantum.QuantumChannels

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have pauli_eq (l : Fin 3) :
      WolkGuhne.pauli l = SteeringEllipsoidFullyEntangledFraction.pauli l := by
    fin_cases l <;> rfl
  have site_eq (m : ℕ) (k : Fin (2 * m)) (A : Matrix (Fin 2) (Fin 2) ℂ) :
      WolkGuhne.siteOp m k A = WidthGradientBalancedCutRefutation.siteOp m k A := rfl
  have spin_eq (m : ℕ) :
      WolkGuhne.totalSpinSq m = WidthGradientBalancedCutRefutation.totalSpinSq m := by
    simp only [WolkGuhne.totalSpinSq, WidthGradientBalancedCutRefutation.totalSpinSq,
      pauli_eq, site_eq]
  have gradient_eq (m : ℕ) :
      WolkGuhne.gradientSq m = WidthGradientBalancedCutRefutation.gradientSq m := by
    simp only [WolkGuhne.gradientSq, WidthGradientBalancedCutRefutation.gradientSq,
      WolkGuhne.gradientWeight, WidthGradientBalancedCutRefutation.gradientWeight,
      pauli_eq, site_eq]
  have separable_iff {X Y : Type} [Fintype X] [Fintype Y]
      (ρ : Matrix (X × Y) (X × Y) ℂ) :
      WolkGuhne.IsSeparable ρ ↔ IptPptSquaredEquivalence.IsSeparable ρ := Iff.rfl
  simpa only [wishpool_target_prop, WidthGradientBalancedCutRefutation.claim,
    spin_eq, gradient_eq, separable_iff] using WidthGradientBalancedCutRefutation.result
