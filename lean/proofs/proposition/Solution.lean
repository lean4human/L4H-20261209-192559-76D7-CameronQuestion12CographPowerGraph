-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.PowerGraphs.CameronQuestion12

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, Cameron.CameronQuestion12,
    SimpleGraph.isP4Free_iff_not_pathGraph_four_isIndContained,
    cameronQuestion12PowerGraph, Cameron.powerGraph] using
    Cameron.cameron_question12_false
