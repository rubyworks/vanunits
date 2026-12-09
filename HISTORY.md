# Release History

## 2.0.0 / Unreleased

VanUnits works again. The last release, 1.5.0, never did: a change to how
units are registered, made shortly before it, lost every unit's conversion,
so no unit could be converted to another outside its own prefixes. This
release repairs that, corrects the unit data, and brings the library up to
current Ruby. It is dedicated to Peter Vanbroekhoven, who wrote the system.

Changes:

* Unit conversions are registered again, so `1.mile.to(km)` and the rest
  work.
* Every unit has its plural name again (`2.gallons`, `3.henries`), as in
  Peter's original data.
* Fix the peta prefix (it was 1e14) and the angstrom (it was 1e-9 m).
* Fix the unit definitions that named units their converter did not know,
  among them all the physical constants.
* The constants in `Van::Units::Constants::MKS` and `CGS` have the units
  their documentation gives. Before, powers and divisions were applied in
  the wrong order.
* Add `week` to the default units.
* Currency: the XMethods web service is gone, so exchange rates are now
  supplied by the program, with `ExchangeRate::Table.rates=`. The `xmethods`
  converter is removed. The `cex` converter remains, with its rates of 2005.
* Fix currency conversion giving the inverse of the rate.
* `require 'van/units_currency'` loads the other units too.
* `"5 cwt".to_value(:uk)` and `"cwt".to_unit(:uk)` accept a converter name.
* Numbers answer `respond_to?` for unit names.
* The `Exception#clean_backtrace` core extension is removed.
* Require Ruby 3.1 or later. Package with a plain gemspec, and test on
  GitHub Actions.

## 1.5.0 / 2010-02-23

Released as the gem's first version, 1.5.0; the repository tag is 1.0.0.

VanUnits is the units system originally underpinning Stick.
Stick has implemented a new experimental unit system, so prior
system is being spun-off as VanUnits.

The components included are the base unit system, the currency
system (which needs an online backend to function), and 
a set of scientific constants utilizing the unit system.

Changes:

* Happy Birthday
