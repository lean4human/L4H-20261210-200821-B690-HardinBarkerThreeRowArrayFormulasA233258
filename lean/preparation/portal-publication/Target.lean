import Mathlib

def hardinA233258Normal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

private instance instDecidableHardinA233258Normal {n : ℕ}
    (A : Fin 3 × Fin n → Fin 6) : Decidable (hardinA233258Normal A) :=
  inferInstanceAs (Decidable (∀ _, (_ → _) ∧ (_ → _)))

def hardinA233258Legal {n : ℕ} (A : Fin 3 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
    (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 3),
      (r = s ∨ r.val = s.val + 1) →
      A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
        (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧
    hardinA233258Normal A

private instance instDecidableHardinA233258Legal {n : ℕ}
    (A : Fin 3 × Fin n → Fin 6) : Decidable (hardinA233258Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def hardinA233258Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 3 × Fin n → Fin 6 => hardinA233258Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, (hardinA233258Count (n + 6) : ℤ) =
    48 * (hardinA233258Count (n + 5) : ℤ) -
      448 * (hardinA233258Count (n + 4) : ℤ) +
      1024 * (hardinA233258Count (n + 3) : ℤ)) ∧
  (1 - 8 * X) * (1 - 40 * X + 128 * X^2) *
    (PowerSeries.mk fun n => (hardinA233258Count n : ℤ)) =
      X * (11 - 392 * X + 3072 * X^2 - 8192 * X^3 + 16384 * X^4)
