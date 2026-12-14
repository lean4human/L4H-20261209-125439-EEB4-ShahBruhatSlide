-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation

private theorem targetChain_iff (u w : List Nat) (c : List (Nat × Nat)) :
    ShahBruhat.Chain u w c ↔ D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Chain u w c := by
  constructor
  · intro chain
    induction chain with
    | nil u => exact D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Chain.nil u
    | cons cover _ ih =>
        exact D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Chain.cons
          (by simpa only [ShahBruhat.Cover,
            D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Cover] using cover)
          (by simpa only [ShahBruhat.swap,
            D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.swap] using ih)
  · intro chain
    induction chain with
    | nil u => exact ShahBruhat.Chain.nil u
    | cons cover _ ih =>
        exact ShahBruhat.Chain.cons
          (by simpa only [ShahBruhat.Cover,
            D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Cover] using cover)
          (by simpa only [ShahBruhat.swap,
            D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.swap] using ih)

private theorem targetHasMonomial_iff (n : Nat) (c : List (Nat × Nat)) (m : List Nat) :
    ShahBruhat.HasMonomial n c m ↔
      D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.HasMonomial n c m := by
  induction c generalizing m with
  | nil => rfl
  | cons p tail ih =>
      simp only [ShahBruhat.HasMonomial,
        D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.HasMonomial, ih]

private theorem targetBadPair_iff (n : Nat) (u w : List Nat) :
    ShahBruhat.BadPair n u w ↔ D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.BadPair n u w := by
  simp only [ShahBruhat.BadPair, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.BadPair,
    targetChain_iff, targetHasMonomial_iff]

private theorem targetCompeting_iff (n : Nat) (u w : List Nat) (c : List (Nat × Nat)) :
    ShahBruhat.Competing n u w c ↔
      D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Competing n u w c := by
  simp only [ShahBruhat.Competing, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Competing,
    targetChain_iff, ShahBruhat.WindowLE, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.WindowLE,
    ShahBruhat.windowCount, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.windowCount]

private theorem targetSlide_iff (u : List Nat) (c d : List (Nat × Nat)) :
    ShahBruhat.Slide u c d ↔ D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Slide u c d := by
  have swap_eq : ShahBruhat.swap = D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.swap := rfl
  simp only [ShahBruhat.Slide, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.Slide, swap_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.claim,
    targetBadPair_iff, targetCompeting_iff, targetSlide_iff] using
    D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation.result
