// feather ignore all

if (os_browser != browser_not_a_browser) {
	__RoomLoaderError("HTML5 is not supported");
}

RoomLoader();

if (ROOMLOADER_DEBUG_VIEW_ENABLED) {
	RoomLoader.__debugView.__RefreshView();
}

__RoomLoaderLogBase($"You're using {__ROOMLOADER_NAME} {__ROOMLOADER_VERSION} ({__ROOMLOADER_DATE}) by Gleb Tsereteli");
