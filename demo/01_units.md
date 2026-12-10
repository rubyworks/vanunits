# Units

VanUnits makes units part of ordinary Ruby expressions. A number followed
by a unit name is a value with that unit.

    require 'van/units'

    include Van::Units

    1.mile.to_s.assert == "1 mile"
    2.5.kg.to_s.assert == "2.5 kg"

Including `Van::Units` also makes the bare unit names available, so a
value can be converted to another unit with `to`.

    1.km.to(m).assert == 1000.m
    1.lb.to(kg).assert == 0.45359237.kg
    2.gallons.to(pints).assert == 16.pints

Units multiply and divide, making new units.

    speed = 100.m / 9.58.s

    speed.unit.assert == m/s

    (2.m * 3.m).assert == 6.to_value(m**2)

And compound units convert like any other.

    (1.bit/s + 8.bytes/s).assert == 65.bit/s

    1.acre.to(yd**2).assert == 4840.sq_yd

    (1.kg * 9.8.m / s**2).to(N).assert == 9.8.N

When two values with compatible units are added, the answer is in the
smaller of the two units.

    (1.m + 5.cm).to_s.assert == "105.0 cm"

    (5.ft + 6.in).assert == 66.in

Units that are not compatible cannot be added, compared or converted.

    TypeError.assert.raised? do
      1.m + 1.s
    end

    (1.m <=> 1.L).assert == nil

Values compare and sort by what they measure.

    (1.m == 100.cm).assert == true

    [3.m, 1.km, 20.cm].sort.assert == [20.cm, 3.m, 1.km]

When the units cancel out, what is left is a plain number.

    (6.m / 2.m).assert == 3

## Strings

Units and values can also be read from strings.

    "m / s".to_unit.assert == m/s

    "1 m / s".to_value.assert == 1.m/s

    1.m.to("cm").assert == 100.cm

    (1.m + "5cm").assert == 105.cm

## Prefixes

SI units take the SI prefixes, by name or by symbol.

    1.kilometer.assert == 1.km

    1.megawatt.to(kW).assert == 1000.kW

Lengths can be squared and cubed by name.

    1.square_foot.to(sq_in).assert == 144.sq_in

Bits and bytes take binary prefixes.

    1.MB.to(kB).assert == 1024.kB
