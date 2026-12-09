import Mathlib.Data.List.Permutation

/-- Swap two positions in a one-line permutation. Positions are zero-based. -/
def ShahBruhat.swap (u : List Nat) (p : Nat × Nat) : List Nat :=
  (u.set p.1 (u.getD p.2 0)).set p.2 (u.getD p.1 0)

/-- An upward cover in strong Bruhat order. -/
def ShahBruhat.Cover (u : List Nat) (p : Nat × Nat) : Prop :=
  p.1 < p.2 ∧ p.2 < u.length ∧ u.getD p.1 0 < u.getD p.2 0 ∧
    ∀ k, p.1 < k → k < p.2 → ¬ (u.getD p.1 0 < u.getD k 0 ∧ u.getD k 0 < u.getD p.2 0)

/-- A list of position swaps specifies a saturated chain from `u` to `w`. -/
inductive ShahBruhat.Chain : List Nat → List Nat → List (Nat × Nat) → Prop where
  | nil (u : List Nat) : ShahBruhat.Chain u u []
  | cons {u w : List Nat} {p : Nat × Nat} {tail : List (Nat × Nat)} :
      ShahBruhat.Cover u p → ShahBruhat.Chain (ShahBruhat.swap u p) w tail →
        ShahBruhat.Chain u w (p :: tail)

/-- Membership in the support of the chain product, by selecting one variable per label. -/
def ShahBruhat.HasMonomial (n : Nat) : List (Nat × Nat) → List Nat → Prop
  | [], m => m = List.replicate (n - 1) 0
  | p :: tail, m => ∃ k, p.1 ≤ k ∧ k < p.2 ∧
      ∃ e, ShahBruhat.HasMonomial n tail e ∧ m = e.modify k (· + 1)

/-- A bad pair is comparable and no chain realizes the union of the chain supports. -/
def ShahBruhat.BadPair (n : Nat) (u w : List Nat) : Prop :=
  (∃ c, ShahBruhat.Chain u w c) ∧
    ¬ ∃ c, ShahBruhat.Chain u w c ∧ ∀ m, ShahBruhat.HasMonomial n c m ↔
      ∃ d, ShahBruhat.Chain u w d ∧ ShahBruhat.HasMonomial n d m

/-- Count labels contained in the half-open variable window `[i,j)`. -/
def ShahBruhat.windowCount (c : List (Nat × Nat)) (i j : Nat) : Nat :=
  (c.filter fun p => decide (i ≤ p.1 ∧ p.2 ≤ j)).length

/-- Componentwise order on the vectors indexed by nonempty contiguous windows. -/
def ShahBruhat.WindowLE (n : Nat) (c d : List (Nat × Nat)) : Prop :=
  ∀ i j, i < j → j < n → ShahBruhat.windowCount c i j ≤ ShahBruhat.windowCount d i j

/-- A competing chain has a minimal window vector in the componentwise order. -/
def ShahBruhat.Competing (n : Nat) (u w : List Nat) (c : List (Nat × Nat)) : Prop :=
  ShahBruhat.Chain u w c ∧ ∀ d, ShahBruhat.Chain u w d →
    ShahBruhat.WindowLE n d c → ShahBruhat.WindowLE n c d

/-- Move the initial value swap after the remaining position swaps, keeping their order. -/
def ShahBruhat.Slide (u : List Nat) (c d : List (Nat × Nat)) : Prop :=
  c ≠ d ∧ ∃ p tail q, c = p :: tail ∧ d = tail ++ [q] ∧
    let v := tail.foldl ShahBruhat.swap u
    (u.getD p.1 0, u.getD p.2 0) = (v.getD q.1 0, v.getD q.2 0)

/-- Shah's Open Problem 3, arXiv:2611.37903v1, p. 12. -/
def wishpool_target_prop : Prop :=
  ∀ (n : Nat) (u w : List Nat), u.Perm (List.range' 1 n) → w.Perm (List.range' 1 n) →
    ShahBruhat.BadPair n u w →
    ∃ c d, ShahBruhat.Competing n u w c ∧ ShahBruhat.Competing n u w d ∧ ShahBruhat.Slide u c d
