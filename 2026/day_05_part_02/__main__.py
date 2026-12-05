from functools import cache

BUTTONS = (
    lambda d: d * 9,
    lambda d: 0 if d <= 9 else int(str(d)[:-1]),
    lambda d: int(str(d).replace("1", "9")),
    lambda d: 9 if d == 0 else int(str(d) + "9"),
    lambda d: int(str(d).replace("0", "6")),
    lambda d: d * 8,
    lambda d: 2 if d == 0 else int(str(d) + "2"),
    lambda d: d // 3,
    lambda d: int(oct(d)[2:]),
)


@cache
def press_all_buttons(display: int) -> set[int]:
    return {button(display) for button in BUTTONS if button(display) < 10_000}


if __name__ == "__main__":
    unique_outputs, new_unique_outputs = {0}, 1
    while new_unique_outputs > 0:
        unique_output_count = len(unique_outputs)
        unique_outputs = {*press_all_buttons(output) for output in unique_outputs}
        new_unique_outputs = len(unique_outputs) - unique_output_count

    print("Day 5 Part 2:", sum(unique_outputs))
