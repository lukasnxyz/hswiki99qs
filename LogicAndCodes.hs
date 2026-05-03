import Asserts (assert)

infixl 3 `equ'`
infixl 2 `impl'`
infixl 2 `xor'`
infixl 2 `or'`
infixl 2 `nor'`
infixl 3 `and'`
infixl 3 `nand'`

-- problem 46
-- Logical conjunction.
and' = undefined

-- problem 46
-- Logical disjunction.
or' = undefined

-- problem 46
-- Logical NAND.
nand' = undefined

-- problem 46
-- Logical NOR.
nor' = undefined

-- problem 46
-- Logical exclusive OR.
xor' = undefined

-- problem 46
-- Logical implication.
impl' = undefined

-- problem 46
-- Logical equivalence.
equ' = undefined

-- problem 46
-- Truth tables for logical expressions.
table = undefined

-- problem 47
-- Truth tables for logical expressions (part 2).
table2 = undefined

-- problem 48
-- Truth tables for logical expressions with any number of variables.
tablen = undefined

-- problem 49
-- Gray codes.
gray = undefined

-- problem 50
-- Huffman codes.
huffman = undefined

main :: IO ()
main = do
  assert
    "table example"
    ([(True,True,True),(True,False,True),(False,True,False),(False,False,False)] :: [(Bool, Bool, Bool)])
    (table (\a b -> and' a (or' a b)))

  assert
    "table2 example"
    ([(True,True,True),(True,False,True),(False,True,False),(False,False,False)] :: [(Bool, Bool, Bool)])
    (table2 (\a b -> a `and'` (a `or'` not b)))

  assert
    "tablen 3 example"
    ([ ([True,True,True],True)
    , ([True,True,False],True)
    , ([True,False,True],True)
    , ([True,False,False],True)
    , ([False,True,True],True)
    , ([False,True,False],True)
    , ([False,False,True],True)
    , ([False,False,False],True)
    ] :: [([Bool], Bool)])
    (tablen (3 :: Int) (\[a,b,c] -> a `and'` (b `or'` c) `equ'` a `and'` b `or'` a `and'` c))

  assert "gray 3" (["000","001","011","010","110","111","101","100"] :: [String]) (gray (3 :: Int))

  assert
    "huffman example"
    ([('a',"0"),('b',"101"),('c',"100"),('d',"111"),('e',"1101"),('f',"1100")] :: [(Char, String)])
    (huffman [('a',45 :: Int),('b',13),('c',12),('d',16),('e',9),('f',5)])
