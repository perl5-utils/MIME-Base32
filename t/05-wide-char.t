use strict;
use warnings;
use Test::More;
use MIME::Base32 qw(encode_base32 decode_base32 encode_base32hex decode_base32hex);

# like MIME::Base64, refuse characters that do not fit in a byte

for my $encode (\&encode_base32, \&encode_base32hex) {
    my $warned = 0;
    local $SIG{__WARN__} = sub { $warned++ };
    eval { $encode->("smile \x{263A}") };
    like($@, qr/^Wide character in subroutine entry/, 'dies on a wide character');
    is($warned, 0, 'no warning');
}

# strings with the UTF-8 flag on but only byte-sized characters still work
my $latin1 = "caf\x{e9}";
utf8::upgrade($latin1);
is(decode_base32(encode_base32($latin1)),       "caf\x{e9}", 'encode_base32: upgraded string round trip');
is(decode_base32hex(encode_base32hex($latin1)), "caf\x{e9}", 'encode_base32hex: upgraded string round trip');

done_testing();
