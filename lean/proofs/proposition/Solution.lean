-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.MeijerZeroCount.Result

-- A counterexample with ψ > 1 refutes Conjecture 1 on its full ψ > 0 range.
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analytic.MeijerZeroCount.Result.result
  intro p a b ha hψ
  have hp : 0 < p := by
    by_contra hnp
    have hp0 : p = 0 := by omega
    subst p
    have himpossible : (1 : ℝ) < 0 := by simpa using hψ
    exact (not_lt_of_ge (zero_le_one : (0 : ℝ) ≤ 1)) himpossible
  have hGamma : _root_.MeijerZeroCount.gammaQuot a b =
      D5.S3.Analytic.MeijerZeroCount.Defs.gammaQuot a b := rfl
  have hMeijerG (x : ℝ) : _root_.MeijerZeroCount.meijerG a b x =
      D5.S3.Analytic.MeijerZeroCount.Defs.meijerG a b x := by
    simp only [_root_.MeijerZeroCount.meijerG, ite_eq_left hψ, hGamma,
      D5.S3.Analytic.MeijerZeroCount.Defs.meijerG]
  have hcount := h p a b hp ha (lt_trans zero_lt_one hψ)
  simpa only [hMeijerG, _root_.MeijerZeroCount.control,
    D5.S3.Analytic.MeijerZeroCount.Defs.control] using hcount
