-- Create table to store input barcodes
CREATE TABLE advent_of_code.barcode
(
			id						SMALLINT	NOT NULL	IDENTITY(1, 1)
	,		c1						CHAR(1)		NOT NULL
	,		c2						CHAR(1)		NOT NULL
	,		c3						CHAR(1)		NULL
	,		c4						CHAR(1)		NULL
	,		c5						CHAR(1)		NULL
	,		c6						CHAR(1)		NULL
	,		c7						CHAR(1)		NULL
	,		c8						CHAR(1)		NULL
	,		full_barcode			AS CONCAT(c1, c2, c3, c4, c5, c6, c7, c8)
	,		shortest_pattern		CHAR(8)		NULL
	,		pattern_length			TINYINT		NULL
	,		CONSTRAINT [pk_advent_of_code_barcode__id] PRIMARY KEY CLUSTERED (id)
);

-- Load in data from barcodes.csv

-- Create temp table of all possible colours
DROP TABLE IF EXISTS #colours;
CREATE TABLE #colours (colour CHAR(1) NOT NULL PRIMARY KEY);
INSERT #colours VALUES ('r'), ('o'), ('y'), ('g'), ('b'), ('v');

-- Generate all possible repeating patterns of length <= 7
DROP TABLE IF EXISTS #patterns;
CREATE TABLE #patterns
(
			c1						CHAR(1)		NOT NULL
	,		c2						CHAR(1)		NOT NULL
	,		c3						CHAR(1)		NOT NULL
	,		c4						CHAR(1)		NOT NULL
	,		c5						CHAR(1)		NOT NULL
	,		c6						CHAR(1)		NOT NULL
	,		c7						CHAR(1)		NOT NULL
	,		c8						CHAR(1)		NOT NULL
	,		full_pattern			AS CONCAT(c1, c2, c3, c4, c5, c6, c7, c8)	UNIQUE
	,		pattern_length			TINYINT		NOT NULL
	,		PRIMARY KEY (c1, c2, c3, c4, c5, c6, c7, c8)
);

-- Generate patterns of length 1
INSERT		#patterns
SELECT		c1.colour, c1.colour, c1.colour, c1.colour, c1.colour, c1.colour, c1.colour, c1.colour
	,		1
FROM		#colours c1;

-- Generate patterns of length 2
INSERT		#patterns
SELECT		c1.colour, c2.colour, c1.colour, c2.colour, c1.colour, c2.colour, c1.colour, c2.colour
	,		2
FROM		#colours c1
CROSS JOIN	#colours c2
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c1.colour, c2.colour, c1.colour, c2.colour, c1.colour, c2.colour)
);

-- Generate patterns of length 3
INSERT		#patterns
SELECT		c1.colour, c2.colour, c3.colour, c1.colour, c2.colour, c3.colour, c1.colour, c2.colour
	,		3
FROM		#colours c1
CROSS JOIN	#colours c2
CROSS JOIN	#colours c3
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c3.colour, c1.colour, c2.colour, c3.colour, c1.colour, c2.colour)
);

-- Generate patterns of length 4
INSERT		#patterns
SELECT		c1.colour, c2.colour, c3.colour, c4.colour, c1.colour, c2.colour, c3.colour, c4.colour
	,		4
FROM		#colours c1
CROSS JOIN	#colours c2
CROSS JOIN	#colours c3
CROSS JOIN	#colours c4
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c3.colour, c4.colour, c1.colour, c2.colour, c3.colour, c4.colour)
);

-- Generate patterns of length 5
INSERT		#patterns
SELECT		c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c1.colour, c2.colour, c3.colour
	,		5
FROM		#colours c1
CROSS JOIN	#colours c2
CROSS JOIN	#colours c3
CROSS JOIN	#colours c4
CROSS JOIN	#colours c5
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c1.colour, c2.colour, c3.colour)
);

-- Generate patterns of length 6
INSERT		#patterns
SELECT		c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c6.colour, c1.colour, c2.colour
	,		6
FROM		#colours c1
CROSS JOIN	#colours c2
CROSS JOIN	#colours c3
CROSS JOIN	#colours c4
CROSS JOIN	#colours c5
CROSS JOIN	#colours c6
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c6.colour, c1.colour, c2.colour)
);

-- Generate patterns of length 7
INSERT		#patterns
SELECT		c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c6.colour, c7.colour, c1.colour
	,		7
FROM		#colours c1
CROSS JOIN	#colours c2
CROSS JOIN	#colours c3
CROSS JOIN	#colours c4
CROSS JOIN	#colours c5
CROSS JOIN	#colours c6
CROSS JOIN	#colours c7
WHERE		NOT EXISTS
(
	SELECT		1
	FROM		#patterns p
	WHERE		p.full_pattern = CONCAT(c1.colour, c2.colour, c3.colour, c4.colour, c5.colour, c6.colour, c7.colour, c1.colour)
);

-- Match barcodes to the generated patterns, taking the shortest
UPDATE		ba
SET			ba.shortest_pattern = pa.full_pattern
	,		ba.pattern_length = ISNULL(pa.pattern_length, 8)
FROM		advent_of_code.barcode ba
OUTER APPLY
(
	SELECT		full_pattern
		,		pattern_length
	FROM
	(
		SELECT		pa.full_pattern
			,		pa.pattern_length
			,		ROW_NUMBER() OVER (ORDER BY pa.pattern_length ASC) rn
		FROM		#patterns pa
		WHERE		(ba.c1 = '?' OR ba.c1 = pa.c1)
		AND			(ba.c2 = '?' OR ba.c2 = pa.c2)
		AND			(ba.c3 IS NULL OR ba.c3 = '?' OR ba.c3 = pa.c3)
		AND			(ba.c4 IS NULL OR ba.c4 = '?' OR ba.c4 = pa.c4)
		AND			(ba.c5 IS NULL OR ba.c5 = '?' OR ba.c5 = pa.c5)
		AND			(ba.c6 IS NULL OR ba.c6 = '?' OR ba.c6 = pa.c6)
		AND			(ba.c7 IS NULL OR ba.c7 = '?' OR ba.c7 = pa.c7)
		AND			(ba.c8 IS NULL OR ba.c8 = '?' OR ba.c8 = pa.c8)
	) pa
	WHERE		rn = 1
) pa;

-- Sum all smallest pattern lengths for the solution
SELECT		SUM(pattern_length) AS [Day 4 Part 1]
FROM		advent_of_code.barcode;
