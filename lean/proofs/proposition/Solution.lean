-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation

set_option autoImplicit false

namespace D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation

private theorem targetChain_iff (u w : List Nat) (c : List (Nat × Nat)) :
    ShahBruhat.Chain u w c ↔ Chain u w c := by
  constructor
  · intro chain
    induction chain with
    | nil u => exact Chain.nil u
    | cons cover _ ih =>
        exact Chain.cons (by simpa only [ShahBruhat.Cover, Cover] using cover)
          (by simpa only [ShahBruhat.swap, swap] using ih)
  · intro chain
    induction chain with
    | nil u => exact ShahBruhat.Chain.nil u
    | cons cover _ ih =>
        exact ShahBruhat.Chain.cons (by simpa only [ShahBruhat.Cover, Cover] using cover)
          (by simpa only [ShahBruhat.swap, swap] using ih)

private theorem targetHasMonomial_iff (n : Nat) (c : List (Nat × Nat)) (m : List Nat) :
    ShahBruhat.HasMonomial n c m ↔ HasMonomial n c m := by
  induction c generalizing m with
  | nil => rfl
  | cons p tail ih => simp only [ShahBruhat.HasMonomial, HasMonomial, ih]

private theorem targetBadPair_iff (n : Nat) (u w : List Nat) :
    ShahBruhat.BadPair n u w ↔ BadPair n u w := by
  simp only [ShahBruhat.BadPair, BadPair, targetChain_iff, targetHasMonomial_iff]

private theorem targetCompeting_iff (n : Nat) (u w : List Nat) (c : List (Nat × Nat)) :
    ShahBruhat.Competing n u w c ↔ Competing n u w c := by
  simp only [ShahBruhat.Competing, Competing, targetChain_iff, ShahBruhat.WindowLE,
    WindowLE, ShahBruhat.windowCount, windowCount]

private theorem targetSlide_iff (u : List Nat) (c d : List (Nat × Nat)) :
    ShahBruhat.Slide u c d ↔ Slide u c d := by
  have swap_eq : ShahBruhat.swap = swap := rfl
  simp only [ShahBruhat.Slide, Slide, swap_eq]

theorem _root_.wishpool_solution : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, targetBadPair_iff, targetCompeting_iff,
    targetSlide_iff] using result

end D5.S0.Certificates.Combinatorics.ShahBruhatSlideRefutation
