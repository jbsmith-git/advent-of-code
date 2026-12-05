import itertools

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


if __name__ == "__main__":
    unique_outputs = {sequence[0](sequence[1](sequence[2](0))) for sequence in itertools.product(BUTTONS, repeat=3)}

    print("Day 5 Part 1:", sum(unique_outputs))
