# VanUnits

[![Gem Version](https://img.shields.io/gem/v/vanunits.svg)](https://rubygems.org/gems/vanunits)
[![CI](https://github.com/rubyworks/vanunits/actions/workflows/ci.yml/badge.svg)](https://github.com/rubyworks/vanunits/actions/workflows/ci.yml)

VanUnits is Peter Vanbroekhoven's units system for Ruby. Units are part of
ordinary Ruby expressions, not strings to be parsed:

```ruby
require 'van/units'

include Van::Units

1.mile.to(km)               #=> 1.6093440000000003 km
1.bit/s + 8.bytes/s         #=> 65.0 bit/s
(60.mi/hr).to(km/hr)        #=> 96.56064000000002 km/hr
(1.kg * 9.8.m / s**2).to(N) #=> 9.8 N
```

It has the SI units with their prefixes, US and UK customary units, bits
and bytes, currencies, and a large set of physical constants.

Peter wrote the system in 2005, and it was the units system of Stick until
it was spun off under his name in 2010. This library is kept in his honor.


## Installation

    gem install vanunits


## Usage

### Values and units

A number followed by a unit name is a value with that unit. Including
`Van::Units` makes the bare unit names available too, for building units
and for saying what to convert to.

```ruby
1.mile.to(feet)       #=> 5280.000000000001 feet
1.acre.to(yd**2)      #=> 4840.0 yd**2
1.gallon.to(self.L)   #=> 3.785411784 L
1.lb.to(kg)           #=> 0.45359237 kg
1.sq_mi.to(km**2)     #=> 2.589988110336001 km**2
```

Units that begin with a capital letter, like `L` and `N`, are found as
constants. Where Ruby does not look for a constant, write `self.L`.

Values add, subtract, multiply, divide and compare. Adding gives the answer
in the smaller of the two units, and units that do not go together raise a
`TypeError`.

```ruby
1.m + 5.cm            #=> 105.0 cm
1.hr - 20.minutes     #=> 40.0 minutes
100.m / 9.58.s        #=> 10.438413361169102 m/s
1.m == 100.cm         #=> true
[3.m, 1.km, 20.cm].max  #=> 1 km
1.m + 1.s             #=> TypeError
```

Units and values can also be read from strings.

```ruby
"m / s".to_unit       #=> m/s
"1 m / s".to_value    #=> 1 m/s
1.m.to("cm")          #=> 100.0 cm
```

### Converters

Some units have the same name but a different size depending on where you
are. VanUnits keeps them apart with converters. A converter can be named
with the unit, or made the current one for a block.

```ruby
1.cwt(:uk).to(lb(:uk))        #=> 112.0 uk_base:lb
1.cwt(:us).to(lb(:us))        #=> 100.0 lb
1.cwt(:uk).to(cwt(:us))       #=> 1.12 cwt

with_unit_converter(:uk) do
  1.cwt.to(lb)                #=> 112.0 lb
end
```

The converters are `default` (SI, US customary, and bits and bytes with
binary prefixes), `si`, `us`, `uk`, and `iec` (bits and bytes with the IEC
prefixes, where a megabyte is 1000 kilobytes and a mebibyte is 1024
kibibytes).

### Currency

Currencies are loaded separately. Exchange rates change, so the program
supplies them: each rate is the value of one unit of the currency in a base
currency of your choosing.

```ruby
require 'van/units_currency'

Table = Van::Units::Converter::ExchangeRate::Table
Table.rates = { :usd => 1.0, :eur => 1.25, :gbp => 1.5 }

10.eur.to(usd)          #=> 12.5 usd
3.gbp + 2.usd           #=> 6.5 usd
100.usd/hr * 8.hr       #=> 800 usd
```

### Constants

A large assortment of physical constants comes in two varieties, with
units and without, and in both MKS (m kg s) and CGS (cm g s) form.

```ruby
require 'van/units/constants'

include Van::Units::Constants

MKS::SPEED_OF_LIGHT              #=> 299792458.0 m/s
CGS::SPEED_OF_LIGHT              #=> 29979245800.0 cm/s

Math::Constants::MKS::SPEED_OF_LIGHT   #=> 299792458.0
```

Big thanks to Daniel Carrera and Brian Gough for their original work on
Math::Constants, from which these numbers derive.

### How it works

[HOWITWORKS.md](HOWITWORKS.md) is Peter's own account of the design.


## What to know

* VanUnits adds `method_missing` to `Numeric`, so that `1.mile` works. A
  name that is not a unit is still a `NoMethodError`.
* There are no temperature scales. Kelvin is a unit, but Celsius and
  Fahrenheit, which need an offset, are not.
* Numbers are computed in floating point, so `1.mile.to(km)` is
  `1.6093440000000003 km`.
* The values of the physical constants are those of the original, from
  around 2000, and have not been updated to later measurements.


## Development

    bundle install
    bundle exec rake        # tests and demos

The tests are in `test/` and run with Rubytest. The demos in `demo/` are
run with QED.


## Authors

* Peter Vanbroekhoven
* Thomas Sawyer
* Daniel Carrera
* Brian Gough


## License

Copyright (c) 2005 Peter Vanbroekhoven, Thomas Sawyer

VanUnits is distributed under the terms of the MIT license.
See [LICENSE.txt](LICENSE.txt).
