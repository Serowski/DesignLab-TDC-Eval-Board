new_project \
    -name {top_m1} \
    -location {C:\Users\kamil\OneDrive\Pulpit\glb_125mhz\GPX2_EVA_ProASIC3\designer\impl2\top_m1_fp} \
    -mode {single}
set_programming_file -file {C:\Users\kamil\OneDrive\Pulpit\glb_125mhz\GPX2_EVA_ProASIC3\designer\impl2\top_m1.pdb}
set_programming_action -action {PROGRAM}
run_selected_actions
save_project
close_project
