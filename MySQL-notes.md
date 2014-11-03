Select rows straight into CSV:

    mysql $DATABASE -e "$QUERY" | tr '\t' ','

The transform is naive as the field data may contain commas which work not be escaped correctly.