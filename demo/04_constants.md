# Constants

VanUnits comes with a large set of physical constants, in two forms.

    require 'van/units/constants'

    include Van::Units

The constants in `Van::Units::Constants` carry their units, in the MKS
system (meters, kilograms, seconds) and the CGS system (centimeters,
grams, seconds).

    MKS = Van::Units::Constants::MKS
    CGS = Van::Units::Constants::CGS

    MKS::SPEED_OF_LIGHT.to_s.assert == "299792458.0 m/s"
    CGS::SPEED_OF_LIGHT.to_s.assert == "29979245800.0 cm/s"

    MKS::SPEED_OF_LIGHT.assert == CGS::SPEED_OF_LIGHT

The same numbers are in `Math::Constants` without units.

    Math::Constants::MKS::SPEED_OF_LIGHT.assert == 2.99792458e8

Many constants are also units in their own right.

    1.lightyear.to(km).value.round.assert == 9460536207070

    2.c.to(km/s).value.round(3).assert == 599584.916
