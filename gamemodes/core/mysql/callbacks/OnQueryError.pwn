public OnQueryError(errorid, const error[], const callback[], const query[], MySQL:handle)
{
	switch(errorid)
	{
		case CR_SERVER_GONE_ERROR:
		{
			printf("Lost connection to server");
		}
		default:
		{
			printf("[MYSQL] Fehler %d: %s | Callback: %s | Query: %s",errorid,error,callback,query);
		}
	}
	return 1;
}