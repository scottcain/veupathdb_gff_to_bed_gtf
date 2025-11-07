#!/usr/bin/perl
use strict;
use warnings;

my $FILEIN = $ARGV[0];
my $FILEOUT= $FILEIN.".fixedExons";

open FILEIN, "<$FILEIN" or die "couldn't open $FILEIN for reading: $!";
open FILEOUT,">$FILEOUT" or die "couldn't open $FILEOUT for writing: $!";

while (<FILEIN>) {
    my @la = split /\t/;
    if ($la[2] and $la[2] =~ 'exon') {
        s/ID=[^;]+;//;
    }
    print FILEOUT;
}

close FILEIN;
close FILEOUT;
