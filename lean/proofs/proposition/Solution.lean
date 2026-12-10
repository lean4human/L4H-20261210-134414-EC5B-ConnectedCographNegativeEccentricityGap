-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Combinatorics.SpectralGraph.Cographs.MannaMandalTuraEccentricityDensity

theorem wishpool_solution : wishpool_target_prop := by
  intro a b ha hab hb
  have hband : (-4 : ℝ) < -1 - Real.sqrt 2 := by
    have hsquare := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    nlinarith [hsquare, sq_nonneg (Real.sqrt (2 : ℝ) - 2)]
  -- Place a smaller open interval inside (a,b) to meet the strict upstream bounds.
  let c := (2 * a + b) / 3
  let d := (a + 2 * b) / 3
  have hac : a < c := by dsimp [c]; linarith
  have hcd : c < d := by dsimp [c, d]; linarith
  have hdb : d < b := by dsimp [d]; linarith
  obtain ⟨V, finite, G, lam, v, hconn, hp4, hcl, hld, hv, he⟩ :=
    D5.S3.Combinatorics.SpectralGraph.Cographs.MannaMandalTuraEccentricityDensity.result
      c d (hband.trans_le (ha.trans hac.le)) hcd (hdb.trans_le hb)
  refine ⟨V, finite, G, lam, v, hconn, ?_, hac.trans hcl, hld.trans hdb, hv, ?_⟩
  · with_unfolding_all exact hp4
  · letI := finite
    -- The first equation uses the survey's maximum rule.
    with_unfolding_all exact he.1
