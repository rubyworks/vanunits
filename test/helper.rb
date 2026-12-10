$LOAD_PATH.unshift File.expand_path('../lib', __dir__)

require 'ae'
require 'van/units'

module Spectrum::World

  # Two values are close when they have the same unit and their numbers
  # differ by no more than the given relative amount.
  def assert_close(expected, actual, delta = 1e-12)
    actual.unit.assert == expected.unit
    assert((actual.value - expected.value).abs <= expected.value.abs * delta,
           "#{actual} is not within #{delta} of #{expected}")
  end

end
