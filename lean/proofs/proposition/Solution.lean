-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.MeijerZeroCount.Result

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analytic.MeijerZeroCount.Result.result
  intro p a b ha hψ
  have hp : 0 < p := by
    by_contra hnp
    have hp0 : p = 0 := by omega
    subst p
    simpa using hψ
  have hcount := h p a b hp ha (lt_trans zero_lt_one hψ)
  simpa only [MeijerZeroCount.meijerG, if_pos hψ, MeijerZeroCount.gammaQuot,
    MeijerZeroCount.control, D5.S3.Analytic.MeijerZeroCount.Defs.meijerG,
    D5.S3.Analytic.MeijerZeroCount.Defs.gammaQuot,
    D5.S3.Analytic.MeijerZeroCount.Defs.control] using hcount
