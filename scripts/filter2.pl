#!/usr/bin/env perl

use feature 'say';
use lib '.';

use Data::Dumper 'Dumper';

use File::Slurper 'read_lines';

use Text::Pipe;

# ------------------------------------------------
# Purpose: Contruct the list of modules to add to ChangeLog2.

my($file_name)	= $ARGV[0];
my(@lines)		= read_lines($file_name);
my($pipe)		= Text::Pipe -> new('List::Grep', code => sub {$_ =~ /^o (.+):$/; $_= $1}); # Returns $_.
my($result)		= $pipe -> filter([@lines]);

say join(', ', sort @$result);
