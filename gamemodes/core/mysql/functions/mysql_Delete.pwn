stock mysql_Delete(const Table[], const Where[], const Is[])
{
    new query[512];
    mysql_format(sqlHandle, query, sizeof(query), "DELETE FROM `%s` WHERE `%s` = '%e'", Table, Where, Is);
	mysql_tquery(sqlHandle, query);
	return 1;
}