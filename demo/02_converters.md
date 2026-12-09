# Converters

Some units have the same name but a different size depending on where
you are. A hundredweight is 112 pounds in the UK and 100 pounds in the US.
VanUnits keeps such units apart with *converters*. A unit belongs to
exactly one converter.

    require 'van/units'

    include Van::Units

The converter can be named when making the value.

    1.cwt(:uk).to(lb(:uk)).assert == 112.lb(:uk)
    1.cwt(:us).to(lb(:us)).assert == 100.lb(:us)

Units from different converters work together.

    1.cwt(:uk).to(cwt(:us)).assert == 1.12.cwt(:us)

Or a converter can be made the current one for a block.

    with_unit_converter(:uk) do
      1.cwt.to(lb).assert == 112.lb
    end

    with_unit_converter(:us) do
      1.cwt.to(lb).assert == 100.lb
    end

The same goes for megabytes, which are 1024 kilobytes by default and
1000 under the IEC rules, where the binary ones are called mebibytes.

    (1.MB / s).to(kB / s).assert == 1024.to_value(kB / s)

    with_unit_converter(:binary_iec_base) do
      (1.MB / s).to(kB / s).assert == 1000.to_value(kB / s)
      1.MiB.to(kiB).assert == 1024.kiB
    end

A value says which converter its unit is from when it is not the
current one.

    1.cwt(:uk).to_s.assert == "1 uk_base:cwt"
