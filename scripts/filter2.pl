#!/usr/bin/env perl

use feature 'say';
use lib '.';

use Data::Dumper 'Dumper';

use File::Slurper 'read_lines';

use Text::Pipe;

# ------------------------------------------------
# Purpose: Contruct the comma-separated list of modules to add to ChangeLog2.
# Typical usage (after running filter1.pl): scripts/filter2.pl /tmp/1.txt.
# If this program dies with a message like: UTF-8 "\xB7" does not map to Unicode,
# then load /tmp/1.txt into the editor, convert the char set to UTF-8, & save the file.
# Then, rerun filter2.pl.

my($file_name)	= $ARGV[0];
my(@lines)		= read_lines($file_name);
my($pipe)		= Text::Pipe -> new('List::Grep', code => sub {$_ =~ /^o (.+):$/; $_= $1}); # Returns $_.
my($result)		= $pipe -> filter([@lines]);

say join(', ', sort @$result);
