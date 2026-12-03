import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
namespace OMA.R_oeis_a399995_R1_H2_R1
open Finset
theorem collision_bound (I : Finset ℕ) (g : ℕ → ℤ) (t : ℤ) :
    let S := I.image g ∪ I.image (fun i => t-g i)
    let f := fun x : ℤ => ((I.filter (fun i => g i=x)).card : ℤ)
    let P := ((I ×ˢ I).filter (fun ij => ij.1 < ij.2 ∧ g ij.1+g ij.2=t)).card
    4*(P:ℤ) + (∑ x ∈ S, (f x-f (t-x))^2) ≤ 2*(∑ x ∈ S,(f x)^2) := by
  dsimp only
  let S := I.image g ∪ I.image (fun i => t-g i)
  let f := fun x : ℤ => ((I.filter (fun i => g i=x)).card : ℤ)
  let U := (I ×ˢ I).filter (fun ij => ij.1 < ij.2 ∧ g ij.1+g ij.2=t)
  let O := (I ×ˢ I).filter (fun ij => g ij.1+g ij.2=t)
  change 4*(U.card:ℤ) + _ ≤ _
  have flip (x : ℤ) (h:x∈S) : t-x ∈ S := by
    rcases mem_union.mp h with h|h
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp h
      exact mem_union_right _ (mem_image.mpr ⟨i,hi,rfl⟩)
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp h
      exact mem_union_left _ (mem_image.mpr ⟨i,hi,by ring⟩)
  have sym : (∑ x ∈ S,f (t-x)^2) = ∑ x ∈ S,f x^2 := by
    apply sum_nbij' (fun x : ℤ => t-x) (fun x : ℤ => t-x)
    · exact flip
    · exact flip
    · intro x _; ring
    · intro x _; ring
    · intros; rfl
  have split : Disjoint U (U.image Prod.swap) := by
    apply disjoint_left.mpr
    rintro ⟨i,j⟩ hij hj
    obtain ⟨⟨x,y⟩,hy,e⟩ := mem_image.mp hj
    have h₁ := (mem_filter.mp hij).2.1
    have h₂ := (mem_filter.mp hy).2.1
    simp only [Prod.swap_prod_mk,Prod.mk.injEq] at e
    omega
  have subs : U ∪ U.image Prod.swap ⊆ O := by
    rintro ⟨i,j⟩ h
    rcases mem_union.mp h with a|a
    · exact mem_filter.mpr ⟨(mem_filter.mp a).1,(mem_filter.mp a).2.2⟩
    · obtain ⟨⟨x,y⟩,hb,e⟩ := mem_image.mp a
      obtain ⟨ei,ej⟩ := Prod.mk.inj e
      subst i; subst j
      have b := mem_filter.mp hb
      exact mem_filter.mpr ⟨mem_product.mpr ⟨(mem_product.mp b.1).2,(mem_product.mp b.1).1⟩,
        by simpa [add_comm] using b.2.2⟩
  have cc := card_le_card subs
  have inj : Function.Injective (Prod.swap : ℕ × ℕ → ℕ × ℕ) := by
    intro x y h
    simpa using congrArg Prod.swap h
  rw [card_union_of_disjoint split,card_image_of_injective _ inj] at cc
  have ff (x : ℤ) : f x = ∑ j ∈ I, (if g j=x then (1:ℤ) else 0) := by
    simp [f]
  have oc : (O.card:ℤ) = ∑ x ∈ S, f x*f (t-x) := by
    calc
      (O.card:ℤ) = ∑ i ∈ I, ∑ j ∈ I, (if g j=t-g i then (1:ℤ) else 0) := by
        rw [←sum_product']
        simp only [Finset.sum_boole]
        congr 1
        apply congrArg Finset.card
        ext ij
        simp only [O,mem_filter,mem_product]
        constructor <;> rintro ⟨h1,h2⟩ <;> exact ⟨h1,by omega⟩
      _ = ∑ i ∈ I,f (t-g i) := by simp_rw [←ff]
      _ = ∑ x ∈ S,f x*f (t-x) := by
        symm
        simp_rw [ff,Finset.sum_mul]
        rw [sum_comm]
        apply sum_congr rfl
        intro i hi
        have hgi : g i ∈ S := mem_union_left _ (mem_image.mpr ⟨i,hi,rfl⟩)
        simp [ite_mul, Finset.sum_ite_eq, hgi]
  have ident : (∑ x ∈ S,(f x-f (t-x))^2) =
      (∑ x ∈ S,f x^2) + (∑ x ∈ S,f (t-x)^2) - 2*(∑ x ∈ S,f x*f (t-x)) := by
    rw [←sum_add_distrib,Finset.mul_sum,←sum_sub_distrib]
    apply sum_congr rfl; intros; ring
  change 4*(U.card:ℤ)+(∑ x ∈ S,(f x-f (t-x))^2) ≤ 2*(∑ x ∈ S,f x^2)
  rw [ident,sym,←oc]
  omega
end OMA.R_oeis_a399995_R1_H2_R1
