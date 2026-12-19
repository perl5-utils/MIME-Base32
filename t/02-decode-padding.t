use strict;
use warnings;
use Test::More;
use MIME::Base32 qw(decode_base32 decode_base32hex);

# RFC 3548 / RFC 4648 test vectors with "=" padding

is(decode_base32("MY======"), "f",     "decode_base32: padded, 1 byte");
is(decode_base32("MZXQ===="), "fo",    "decode_base32: padded, 2 bytes");
is(decode_base32("MZXW6==="), "foo",   "decode_base32: padded, 3 bytes");
is(decode_base32("MZXW6YQ="), "foob",  "decode_base32: padded, 4 bytes");
is(decode_base32("MZXW6YTB"), "fooba", "decode_base32: no padding needed");
is(decode_base32("mzxw6==="), "foo",   "decode_base32: padded, lower case");

is(decode_base32hex("CO======"), "f",     "decode_base32hex: padded, 1 byte");
is(decode_base32hex("CPNG===="), "fo",    "decode_base32hex: padded, 2 bytes");
is(decode_base32hex("CPNMU==="), "foo",   "decode_base32hex: padded, 3 bytes");
is(decode_base32hex("CPNMUOG="), "foob",  "decode_base32hex: padded, 4 bytes");
is(decode_base32hex("CPNMUOJ1"), "fooba", "decode_base32hex: no padding needed");

done_testing();
