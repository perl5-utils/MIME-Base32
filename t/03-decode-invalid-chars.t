use strict;
use warnings;
use Test::More;
use MIME::Base32 qw(decode_base32 decode_base32hex);

# whitespace and characters outside the alphabet are skipped

is(decode_base32("MZXW6YTB\nMZXW6YTB"),  "foobafooba", "decode_base32: skips newline");
is(decode_base32(" MZXW 6YTB\r\n"),      "fooba",      "decode_base32: skips spaces and CRLF");
is(decode_base32("M1Z8X0W6YTB"),         "fooba",      "decode_base32: skips 0, 1, 8 and 9");
is(decode_base32("MZ\tXW\x{1f}6YTB"),    "fooba",      "decode_base32: skips control characters");

is(decode_base32hex("CPNMUOJ1\nCPNMUOJ1"), "foobafooba", "decode_base32hex: skips newline");
is(decode_base32hex(" CPNM UOJ1\r\n"),     "fooba",      "decode_base32hex: skips spaces and CRLF");
is(decode_base32hex("CPNMWXYZUOJ1"),       "fooba",      "decode_base32hex: skips W-Z");

done_testing();
