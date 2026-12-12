use strict;
use warnings;

sub count_words {
    my ($text) = @_;
    my %counts;

    for my $token (split /\s+/, $text) {
        $token = lc $token;
        $token =~ s/\A[^\p{L}\p{N}]+//;
        $token =~ s/[^\p{L}\p{N}]+\z//;
        next if $token eq '';
        ++$counts{$token};
    }

    return \%counts;
}

sub sorted_lines {
    my ($counts) = @_;
    return map { "$_ $counts->{$_}" }
        sort { $counts->{$b} <=> $counts->{$a} || $a cmp $b }
        keys %{$counts};
}

sub main {
    if (@ARGV != 1) {
        print STDERR "Usage: perl wordfreq-pl.pl <file.txt>\n";
        return 2;
    }

    my $path = $ARGV[0];
    open my $file, '<:encoding(UTF-8)', $path or do {
        print STDERR "wordfreq-pl: cannot open '$path': $!\n";
        return 1;
    };
    local $/;
    my $text = <$file>;
    close $file;

    my $counts = count_words(defined $text ? $text : '');
    my @lines = sorted_lines($counts);
    if (@lines) {
        print "$_\n" for @lines;
    } else {
        print "wordfreq-pl: none\n";
    }

    return 0;
}

unless (caller) {
    exit main();
}

1;
