forward onLoadStrassenSchilder();
public onLoadStrassenSchilder() {
	new rows, ModelID = 0, Database = 0;
	cache_get_row_count(rows);
	if(rows) {
		for(new i = 0; i < rows; i++) {
			if(i >= MAX_SCHILDER) break;
			cache_get_value_name_int(i, "ID", Database);
			cache_get_value_name_int(i, "ModelID", ModelID);
			cache_get_value_name_float(i, "PosX", SchildInfo[i][oPosX]); 
			cache_get_value_name_float(i, "PosY", SchildInfo[i][oPosY]); 
			cache_get_value_name_float(i, "PosZ", SchildInfo[i][oPosZ]); 
			cache_get_value_name_float(i, "PosA", SchildInfo[i][oPosA]);

			SchildInfo[i][dbID] = Database;
			SchildInfo[i][Erstellt] = true;
			SchildInfo[i][ID] = CreateDynamicObject(ModelID,SchildInfo[i][oPosX],SchildInfo[i][oPosY],SchildInfo[i][oPosZ],0.0,0.0,SchildInfo[i][oPosA]);
		}
	}
	printf("MYSQL: Es wurden '%d' Strassenschilder geladen und erstellt.", rows);
	return 1;
}