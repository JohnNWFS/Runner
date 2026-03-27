function add_stack(stack_array, repeat_count) {
    var stack_struct = {
        stack: stack_array,
        repeat_count: repeat_count
    };
    array_push(global.terrain_stacks, stack_struct);
}