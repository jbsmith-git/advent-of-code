def import_input() -> tuple[str]:
    with open("input.txt", "r") as input_file:
        file_contents = input_file.read()

    barcode = tuple(file_contents.replace("\n", ""))
    return barcode


def test_pattern_length(barcode: tuple[str], length: int) -> bool:
    """Test that each offset from 0 -> length - 1 only ever presents at most one unique non-'?' colour."""

    for offset in range(length):
        offset_barcode_values = {
            barcode[length * i + offset]
            for i in range(0, len(barcode) // length + 1)
            if length * i + offset < len(barcode)
        }

        if len(offset_barcode_values.difference({"?"})) >= 2:
            return False

    return True


if __name__ == "__main__":
    barcode = import_input()

    # Test each length of pattern until one works
    for length in range(1, len(barcode) + 1):
        if test_pattern_length(barcode, length):
            break

    print("Day 4 Part 2:", length)
