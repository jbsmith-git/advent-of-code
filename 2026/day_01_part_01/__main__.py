import math


def import_input() -> tuple[int]:
    with open("input.txt", "r") as input_file:
        input_lines = input_file.readlines()

    return tuple(int(line.strip()) for line in input_lines)


if __name__ == "__main__":
    ids = import_input()
    unique_ids = tuple(set(ids))
    most_common_ids = sorted(unique_ids, key=lambda id: ids.count(id), reverse=True)[:3]

    print("Day 1 Part 1:", math.prod(most_common_ids))
