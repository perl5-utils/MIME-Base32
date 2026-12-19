use strict;
use warnings;
use Test::More;
use MIME::Base32 qw(
    encode_base32 decode_base32 encode_base32_padded
    encode_base32hex decode_base32hex encode_base32hex_padded
);

# RFC 4648 section 10 test vectors

my @vectors = (
    [ '',       '',                 ''                 ],
    [ 'f',      'MY======',         'CO======'         ],
    [ 'fo',     'MZXQ====',         'CPNG===='         ],
    [ 'foo',    'MZXW6===',         'CPNMU==='         ],
    [ 'foob',   'MZXW6YQ=',         'CPNMUOG='         ],
    [ 'fooba',  'MZXW6YTB',         'CPNMUOJ1'         ],
    [ 'foobar', 'MZXW6YTBOI======', 'CPNMUOJ1E8======' ],
);

for my $v (@vectors) {
    my ($plain, $b32, $b32hex) = @$v;
    (my $b32_bare    = $b32)    =~ s/=+\z//;
    (my $b32hex_bare = $b32hex) =~ s/=+\z//;

    is(encode_base32_padded($plain),    $b32,         "encode_base32_padded('$plain')");
    is(encode_base32($plain),           $b32_bare,    "encode_base32('$plain') is not padded");
    is(decode_base32($b32),             $plain,       "decode_base32('$b32')");

    is(encode_base32hex_padded($plain), $b32hex,      "encode_base32hex_padded('$plain')");
    is(encode_base32hex($plain),        $b32hex_bare, "encode_base32hex('$plain') is not padded");
    is(decode_base32hex($b32hex),       $plain,       "decode_base32hex('$b32hex')");
}

is(encode_base32_padded(undef),    '', 'encode_base32_padded: undef passed');
is(encode_base32hex_padded(undef), '', 'encode_base32hex_padded: undef passed');

done_testing();
