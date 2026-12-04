"""Generate barcodes.csv from input.txt, to be loaded into SQL Server"""

if __name__ == "__main__":
    # Read the contents of input.txt
    with open("input.txt", "r") as input_file:
        lines = input_file.readlines()

    # Add commas between each colour in the barcodes
    max_barcode_length = max(len(line.strip()) for line in lines)
    separated_barcodes = [",".join(list(line.strip())) for line in lines]

    # Add commas on to the end of shorter barcodes, so the number of columns is the same for each row
    for b, barcode in enumerate(separated_barcodes):
        if barcode.count(",") < max_barcode_length - 1:
            separated_barcodes[b] += "," * (max_barcode_length - 1 - barcode.count(","))

    # Write comma separated barcodes to a .csv file
    with open("barcodes.csv", "w") as barcodes_file:
        # Add header row c1,c2,c3,...
        barcodes_file.write(",".join([f"c{c}" for c in range(1, max_barcode_length + 1)]) + "\n")
        for barcode in separated_barcodes:
            barcodes_file.write(barcode + "\n")
