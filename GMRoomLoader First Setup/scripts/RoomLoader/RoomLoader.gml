// feather ignore all

/// Main GMRoomLoader interface. Manages room Data, Loading Full Rooms, Instances and Tilemaps, Screenshotting, State management and Layer Name Filtering.
/// Initialized internally, no additional setup required.
/// Call public methods using the RoomLoader.MethodName(<arguments>); syntax.
/// 
/// @returns {Struct.RoomLoader}
/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/overview
function RoomLoader() {
	#region Data: Initialization
	
	/// Initializes data for all given rooms.
	/// 
	/// @param {Asset.GMRoom} ...rooms The rooms to initialize data for. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainit
	static DataInit = function() {
		/*@ignore*/ static _methodName = "DataInit";
		
		var _i = 0; repeat (argument_count) {
			__data.__Add(argument[_i], _methodName);
			_i++;
		}
		
		return self;
	};
	
	/// Initializes data for all rooms in the given array.
	/// 
	/// @param {Array<Asset.GMRoom>} rooms The array of rooms to initialize data for.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitarray
	static DataInitArray = function(_rooms) {
		/*@ignore*/ static _methodName = "DataInitArray";
		
		__RoomLoaderCatchArray(__messagePrefix, _methodName, _rooms);
		
		var _i = 0; repeat (array_length(_rooms)) {
			__data.__Add(_rooms[_i], _methodName);
			_i++;
		}
		
		return self;
	};
	
	/// Initializes data for all rooms starting with the given prefix. Returns an array of found rooms.
	/// 
	/// @param {String} prefix The prefix used to filter room names.
	/// 
	/// @returns {Array<Asset.GMRoom>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitprefix
	static DataInitPrefix = function(_prefix) {
		/*@ignore*/ static _methodName = "DataInitPrefix";
		
		__RoomLoaderCatchString(__messagePrefix, _methodName, _prefix);
		
		var _allRooms = __allRooms;
		var _rooms = undefined;
		with ({_prefix}) {
			_rooms = array_filter(_allRooms, function(_room) {
				var _name = room_get_name(_room);
				return string_starts_with(_name, _prefix);
			});
		}
		
		var _n = array_length(_rooms);
		if (_n == 0) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Could not find any rooms starting with \"{_prefix}\"");
			return _rooms;
		}
		
		var _i = 0; repeat (_n) {
			__data.__Add(_rooms[_i], _methodName);
			_i++;
		}
		
		return _rooms;
	};
	
	/// Initializes data for all rooms with the given tag assigned. Returns an array of found rooms.
	/// 
	/// @param {String} tag The tag to extract rooms from.
	/// 
	/// @returns {Array<Asset.GMRoom>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainittag
	static DataInitTag = function(_tag) {
		/*@ignore*/ static _methodName = "DataInitTag";
		__RoomLoaderCatchString(__messagePrefix, _methodName, _tag);
		
		var _rooms = tag_get_asset_ids(_tag, asset_room);
		var _n = array_length(_rooms);
		if (_n == 0) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Could not find any rooms with the \"{_tag}\" tag assigned");
			return _rooms;
		}
		
		var _i = 0; repeat (_n) {
			__data.__Add(_rooms[_i], _methodName);
			_i++;
		}
		
		return _rooms;
	};
	
	/// Initializes data for all rooms in the project except those listed in the blacklist array.
	/// Returns an array of initialized rooms after applying the blacklist, if provided.
	/// 
	/// @param {Array<Asset.GMRoom>} blacklist The rooms to NOT initialize data for. [Default: empty]
	/// 
	/// @returns {Array<Asset.GMRoom>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitall
	static DataInitAll = function(_blacklist = []) {
		/*@ignore*/ static _methodName = "DataInitAll";
		
		__RoomLoaderCatchArray(__messagePrefix, _methodName, _blacklist);
		
		var _rooms = undefined;
		if (array_length(_blacklist) > 0) {
			var _allRooms = __allRooms;
			with ({_blacklist}) {
				_rooms = array_filter(_allRooms, function(_room) {
					return not array_contains(_blacklist, _room);
				});
			}
		}
		else {
			_rooms = variable_clone(__allRooms);
		}
		
		var _i = 0; repeat (array_length(_rooms)) {
			__data.__Add(_rooms[_i], _methodName);
			_i++;
		}
		
		return _rooms;
	};
	
	#endregion
	#region Data: Removal
	
	/// Removes data for all given rooms.
	/// 
	/// @param {Asset.GMRoom} ...rooms The rooms to remove data for. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataremove
	static DataRemove = function() {
		/*@ignore*/ static _methodName = "DataRemove";
		
		var _i = 0; repeat (argument_count) {
			__data.__Remove(argument[_i], _methodName);
			_i++;
		}
		
		return self;
	};
	
	/// Removes data for all rooms in the given array.
	/// 
	/// @param {Array<Asset.GMRoom>} rooms The array of rooms to remove data for.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataremovearray
	static DataRemoveArray = function(_rooms) {
		/*@ignore*/ static _methodName = "DataRemoveArray";
		
		__RoomLoaderCatchArray(__messagePrefix, _methodName, _rooms);
		
		var _i = 0; repeat (array_length(_rooms)) {
			__data.__Remove(_rooms[_i], _methodName);
			_i++;
		}
		
		return self;
	};
	
	/// Removes data for all rooms starting with the given prefix.
	/// 
	/// @param {String} prefix The prefix used to filter room names.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataremoveprefix
	static DataRemovePrefix = function(_prefix) {
		/*@ignore*/ static _methodName = "DataRemovePrefix";
		
		__RoomLoaderCatchString(__messagePrefix, _methodName, _prefix);
		
		var _removed = false;
		var _pool = __data.__pool;
		var _names = struct_get_names(_pool);
		var _i = 0; repeat (array_length(_names)) {
			var _name = _names[_i];
			if (string_starts_with(_name, _prefix)) {
				struct_remove(_pool, _names[_i]);
				__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Removed data for <{_name}>");
				_removed = true;
			}
			_i++;
		}
		
		if (not _removed) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Could not find any rooms starting with \"{_prefix}\"");
		}
		
		return self;
	};
	
	/// Removes data for all rooms with the given tag assigned.
	/// 
	/// @param {String} tag The tag to extract rooms from.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataremovetag
	static DataRemoveTag = function(_tag) {
		/*@ignore*/ static _methodName = "DataRemoveTag";
		
		__RoomLoaderCatchString(__messagePrefix, _methodName, _tag);
		
		var _rooms = tag_get_asset_ids(_tag, asset_room);
		var _n = array_length(_rooms);
		if (_n == 0) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Could not find any rooms with the \"{_tag}\" tag assigned");
			return self;
		}
		
		var _i = 0; repeat (_n) {
			__data.__Remove(_rooms[_i], _methodName);
			_i++;
		}
		
		return self;
	};
	
	/// Clears all initialized room data.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataclear
	static DataClear = function() {
		/*@ignore*/ static _methodName = "DataClear";
		
		if (struct_names_count(__data.__pool) == 0) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, "There's no data to clear");
			return self;
		}
		
		__data.__pool = {};
		__RoomLoaderLogMethod(__messagePrefix, _methodName, "Data cleared");
		
		return self;
	};
	
	#endregion
	#region Data: Status & Getters
	
	/// Returns whether the data for the given room is initialized (`true`) or not (`false`).
	/// 
	/// @param {Asset.GMRoom} room The room to check.
	/// 
	/// @returns {Bool}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#dataisinitialized
	static DataIsInitialized = function(_room) {
		__RoomLoaderCatchNonRoom(__messagePrefix, "DataIsInitialized", _room, $"check whether data is initialized for");
		
		return struct_exists(__data.__pool, room_get_name(_room));
	};
	
	/// Returns the width of the given room.
	/// 
	/// @param {Asset.GMRoom} room The room to get the width for.
	/// 
	/// @returns {Real}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagetwidth
	static DataGetWidth = function(_room) {
		/*@ignore*/ static _methodName = "DataGetWidth";
		
		var _data = __GetData(_room, _methodName, "get width for");
		
		return _data.__width;
	};
	
	/// Returns the height of the given room.
	/// 
	/// @param {Asset.GMRoom} room The room to get the height for.
	/// 
	/// @returns {Real}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagetheight
	static DataGetHeight = function(_room) {
		/*@ignore*/ static _methodName = "DataGetHeight";
		
		var _data = __GetData(_room, _methodName, "get height for");
		
		return _data.__height;
	};
	
	/// Returns an array of layer names from the given room, in the order defined in the room editor. Can be safely changed since the internal data is not touched.
	/// 
	/// @param {Asset.GMRoom} room The room to get an array of layer names from.
	/// 
	/// @returns {Array<String>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagetlayernames
	static DataGetLayerNames = function(_room) {
		/*@ignore*/ static _methodName = "DataGetLayerNames";
		
		var _data = __GetData(_room, _methodName, "get layer names for");
		
		return array_map(_data.__layersPool, function(_layer) {
			return _layer.__layerData.name;
		});
	};
	
	/// Returns an array of instance data structs.
	/// See format specifics in the docs: https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#struct-format
	/// The returned data is safe to modify unless `ROOMLOADER_CLONE_DATA` is set to `false`.
	/// 
	/// You can narrow the results with the optional [object] and [layerName] arguments.
	/// Provide [object] to return data only for instances of the given object, [layerName] to return data only for instances on the given layer,
	/// or both together to combine the two filters.
	/// 
	/// @param {Asset.GMRoom} room The room to get instances data from.
	/// @param {Asset.GMObject} object The object to filter instances by. Only instances of the given object will be included. [Default: `undefined` (no filter)]
	/// @param {String} layerName The layer name to filter instances by. Only instances on the given layer will be included. [Default: `undefined` (no filter)]
	/// 
	/// @returns {Array<Struct>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagetinstances
	static DataGetInstances = function(_room, _obj = undefined, _layerName = undefined) {
		/*@ignore*/ static _methodName = "DataGetInstances";
		
		var _data = __GetData(_room, _methodName, "get instances data from");
		var _pool = _data.__instancesPool;
		
		if (_layerName != undefined) {
			var _layer = _data.__layersLut[$ _layerName];
			if (_layer == undefined) {
				__RoomLoaderErrorMethod(__messagePrefix, _methodName, $"Layer \"{_layerName}\" doesn't exist");
			}
			if (not is_instanceof(_layer, __RoomLoaderDataLayerInstance)) {
				__RoomLoaderErrorMethod(__messagePrefix, _methodName, $"Layer \"{_layerName}\" is not an Instance layer");
			}
			_pool = _layer.__instances;
		}
		
		if (_obj != undefined) {
			with ({_obj}) {
				_pool = array_filter(_pool, function(_inst) {
					return (_inst.object == _obj);
				});
			}
		}
		
		return (ROOMLOADER_CLONE_DATA ? variable_clone(_pool) : _pool);
	};
	
	/// Returns an instance data struct for the given room instance inside the given room.
	/// See format specifics in the docs: https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#struct-format
	/// The returned data is safe to modify unless `ROOMLOADER_CLONE_DATA` is set to `false`.
	/// 
	/// @param {Asset.GMRoom} room The room to get instance data from.
	/// @param {Id.Instance} id The room ID of the instance to get data for.
	/// 
	/// @returns {Struct,Undefined}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagetinstance
	static DataGetInstance = function(_room, _id) {
		/*@ignore*/ static _methodName = "DataGetInstance";
		
		var _data = __GetData(_room, _methodName, "get instance data from");
		var _pool = _data.__instancesPool;
		var _index = -1;
		with ({_id}) {
			_index = array_find_index(_pool, function(_inst) {
				return (_inst.id == _id);
			});
		}
		
		if (_index == -1) return undefined;
		
		var _instanceData = _pool[_index];
		return (ROOMLOADER_CLONE_DATA ? variable_clone(_instanceData) : _instanceData);
	};
	
	/// Returns a `{tileset, width, height, tiles}` data struct for the tilemap from the given layer in the given room.
	/// The `tiles` array is laid out in `x, y, tileData` data sets for each tile: `[x, y, tileData, x, y, tileData, ...]`,
	/// where `x` and `y` are tile coordinates in tilemap space and `tileData` is the tile data used in tilemap functions.
	/// The `tiles` array is safe to modify unless `ROOMLOADER_CLONE_DATA` is set to `false`.
	/// 
	/// @param {Asset.GMRoom} room The room to get tilemap data from.
	/// @param {String} layerName The Tile layer name to get tilemap data from.
	/// 
	/// @returns {Struct}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datagettilemap
	static DataGetTilemap = function(_room, _layerName) {
		/*@ignore*/ static _methodName = "DataGetTilemap";
		
		var _data = __GetData(_room, _methodName, "get tilemap data from");
		var _layer = _data.__tilemapsLut[$ _layerName];
		
		if (_layer == undefined) {
			__RoomLoaderErrorMethod(__messagePrefix, _methodName, $"There's no \"{_layerName}\" tile layer in the \"{room_get_name(_room)}\" room");
		}
		
		return _layer.__GetData();
	};
	
	#endregion
	
	#region Loading
	
	/// Loads all layers and elements of the given room at the given coordinates, with optional Origin, Asset Type filtering, scaling and rotation.
	/// Returns an instance of RoomLoaderPayload if `ROOMLOADER_DELIVER_PAYLOAD` is `true`, `undefined` otherwise.
	/// 
	/// @param {Asset.GMRoom} room The room to load.
	/// @param {Real} x The x coordinate to load the room at.
	/// @param {Real} y The y coordinate to load the room at.
	/// @param {Real} xOrigin The x origin to load the room at. [Default: `State.XOrigin` if set, or `ROOMLOADER_DEFAULT_XORIGIN`]
	/// @param {Real} yOrigin The y origin to load the room at. [Default: `State.YOrigin` if set, or `ROOMLOADER_DEFAULT_YORIGIN`]
	/// @param {Real} flags The flags (`ROOMLOADER_FLAG_<NAME>`) used to filter which asset types are loaded. [Default: `State.Flags` if set, or `ROOMLOADER_DEFAULT_FLAGS`]
	/// @param {Real} xScale The horizontal scale to load the room at. [Default: `State.XScale` if set, or `1`]
	/// @param {Real} yScale The vertical scale to load the room at. [Default: `State.YScale` if set, or `1`]
	/// @param {Real} angle The angle to load the room at. [Default: `State.Angle` if set, or `0`]
	/// 
	/// @returns {Struct.RoomLoaderPayload,Undefined}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#load
	static Load = function(_room, _x, _y, _xOrigin = __xOrigin, _yOrigin = __yOrigin, _flags = __flags, _xScale = __xScale, _yScale = __yScale, _angle = __angle) {
		/*@ignore*/ static _methodName = "Load";
		/*@ignore*/ static _nonRoomMessage = "load";
		/*@ignore*/ static _benchMessage = "Loaded";
		
		var _data = __GetData(_room, _methodName, _nonRoomMessage);
		
		__ROOMLOADER_BENCH_START;
		if (ROOMLOADER_DELIVER_PAYLOAD) {
			__payload = new RoomLoaderPayload(_room);
		}
		_data.__Load(_x, _y, _xOrigin, _yOrigin, _flags, _xScale, _yScale, _angle);
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, _benchMessage, _room);
		
		__ResetState();
		
		return (ROOMLOADER_DELIVER_PAYLOAD ? __payload : undefined);
	};
	
	/// Loads all instances from the given room at the given coordinates, with optional Origin, scaling and rotation.
	/// Unlike [.Load()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#load), all instances are placed onto the given layer (or depth) instead of their original room layers.
	/// Returns an array of loaded instance IDs.
	///
	/// @param {Asset.GMRoom} room The room to load instances from.
	/// @param {Real} x The x coordinate to load instances at.
	/// @param {Real} y The y coordinate to load instances at.
	/// @param {Id.Layer, String, Real} layerOrDepth The layer ID, layer name or depth to create instances on.
	/// @param {Real} xOrigin The x origin to load instances at. [Default: `State.XOrigin` if set, or `ROOMLOADER_DEFAULT_XORIGIN`]
	/// @param {Real} yOrigin The y origin to load instances at. [Default: `State.YOrigin` if set, or `ROOMLOADER_DEFAULT_YORIGIN`]
	/// @param {Real} xScale The horizontal scale transformation applied to instance position and scale. [Default: `State.XScale` if set, or `1`]
	/// @param {Real} yScale The vertical scale transformation applied to instance position and scale. [Default: `State.YScale` if set, or `1`]
	/// @param {Real} angle The angle applied to instance position and rotation. [Default: `State.Angle` if set, or `0`]
	/// 
	/// @returns {Array<Id.Instance>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadinstances
	static LoadInstances = function(_room, _x, _y, _layerOrDepth, _xOrigin = __xOrigin, _yOrigin = __yOrigin, _xScale = __xScale, _yScale = __yScale, _angle = __angle) {
		/*@ignore*/ static _methodName = "LoadInstances";
		/*@ignore*/ static _nonRoomMessage = "load instances from";
		
		var _data = __GetData(_room, _methodName, _nonRoomMessage);
		
		var _func = undefined;
		if (is_real(_layerOrDepth)) {
			_func = instance_create_depth;
		}
		else if (is_string(_layerOrDepth) or is_handle(_layerOrDepth)) {
			_func = instance_create_layer;
		}
		else {
			var _message = $"Could not load instances at layer or depth <{_layerOrDepth}>.\nExpected <Real, String or Id.Layer>, got <{typeof(_layerOrDepth)}>";
			__RoomLoaderErrorMethod(__messagePrefix, _methodName, _message);
		}
		
		__ROOMLOADER_BENCH_START;
		var _instancesData = _data.__instancesPool;
		var _n = array_length(_instancesData);
		var _instances = array_create(_n, noone);
		
		if (__ROOMLOADER_NOTRANSFORM) {
			var _xOffset = _x - (_data.__width * _xOrigin);
			var _yOffset = _y - (_data.__height * _yOrigin);
			
			var _i = 0; repeat (_n) {
				var _iData = _instancesData[_i];
				var _iX = _iData.x + _xOffset;
				var _iY = _iData.y + _yOffset;
				var _inst = _func(_iX, _iY, _layerOrDepth, _iData.object, _iData.preCreate);
				__ROOMLOADER_INST_CC;
				_instances[_i] = _inst;
				_i++;
			}
		}
		else {
			var _xOffset = _data.__width * _xScale * _xOrigin;
			var _yOffset = _data.__height * _yScale * _yOrigin;
			
			var _cos = dcos(_angle);
			var _sin = dsin(_angle);
			
			var _x1 = _x - ((_xOffset * _cos) + (_yOffset * _sin));
			var _y1 = _y - ((-_xOffset * _sin) + (_yOffset * _cos));
			
			var _i = 0; repeat (_n) {
				var _iData = _instancesData[_i];
				
				__ROOMLOADER_INST_TRANSFORM_PRELOAD;
				var _inst = _func(_iX, _iY, _layerOrDepth, _iData.object, _preCreate);
				_instances[_i] = _inst;
				__ROOMLOADER_INST_TRANSFORM_POSTLOAD;
				
				_i++;
			}
		}
		
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, "Loaded instances from", _room);
		__ResetState();
		
		return _instances;
	};
	
	/// Loads a tilemap from the given room and source layer at the given coordinates. The tilemap is created on the target layer at an optional origin, with optional mirroring, flipping, rotation and tileset. Angle must be a multiple of `90` degrees, otherwise nothing is loaded.
	/// Returns the loaded tilemap ID, or `undefined` if nothing was loaded. If the tilemap is merged, returns the existing tilemap's ID.
	///
	/// @param {Asset.GMRoom} room The room to load a tilemap from.
	/// @param {Real} x The x coordinate to load the tilemap at.
	/// @param {Real} y The y coordinate to load the tilemap at.
	/// @param {String} sourceLayerName The source layer name to load a tilemap from.
	/// @param {Id.Layer, String} targetLayer The target layer to create the tilemap on. [Default: `sourceLayerName`]
	/// @param {Real} xOrigin The x origin to load the tilemap at. [Default: `State.XOrigin` if set, or `ROOMLOADER_DEFAULT_XORIGIN`]
	/// @param {Real} yOrigin The y origin to load the tilemap at. [Default: `State.YOrigin` if set, or `ROOMLOADER_DEFAULT_YORIGIN`]
	/// @param {Bool} mirror? Mirror the loaded tilemap? [Default: `State.XScale < 0`, or `false`]
	/// @param {Bool} flip? Flip the loaded tilemap? [Default: `State.YScale < 0`, or `false`]
	/// @param {Real} angle The angle to load the tilemap at. [Default: `State.Angle` if set, or `0`]
	/// @param {Asset.GMTileset} tileset The tileset to use for the tilemap. [Default: `State.Tileset` if set, or source]
	/// 
	/// @returns {Id.Tilemap,Undefined}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadtilemap
	static LoadTilemap = function(_room, _x, _y, _sourceLayerName, _targetLayer = _sourceLayerName, _xOrigin = __xOrigin, _yOrigin = __yOrigin, _mirror = (__xScale < 0), _flip = (__yScale < 0), _angle = __angle, _tileset = __tileset) {
		/*@ignore*/ static _methodName = "LoadTilemap";
		/*@ignore*/ static _nonRoomMessage = "load tilemaps from";
		
		if (not layer_exists(_targetLayer)) {
			__RoomLoaderErrorMethod(__messagePrefix, _methodName, $"Target layer \"{_targetLayer}\" doesn't exist in the current room");
		}
		
		var _roomData = __GetData(_room, _methodName, _nonRoomMessage);
		var _tilemapData = _roomData.__tilemapsLut[$ _sourceLayerName];
		
		if (_tilemapData == undefined) {
			__RoomLoaderErrorMethod(__messagePrefix, _methodName, $"Source layer \"{_sourceLayerName}\" doesn't exist in the \"{room_get_name(_room)}\" room");
		}
		if ((_angle mod 90) != 0) {
			__RoomLoaderLogMethod(__messagePrefix, _methodName, $"Could not load tilemap. Angle must be a multiple of 90, got {_angle}");
			__ResetState();
			return undefined;
		}
		
		__ROOMLOADER_BENCH_START;
		if ((not _mirror) and (not _flip) and (_angle == 0)) {
			_x -= _roomData.__width * _xOrigin;
			_y -= _roomData.__height * _yOrigin;
			var _tilemap = _tilemapData.__CreateTilemap(_targetLayer, _x, _y, _tileset);
		}
		else {
			var _xScale = (_mirror ? -1 : 1);
			var _yScale = (_flip ? -1 : 1);
			var _tilemap = _tilemapData.__CreateTilemapTransformed(_targetLayer, _x, _y, _xScale, _yScale, _angle, _xOrigin, _yOrigin, _tileset);
		}
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, $"Loaded tilemap from layer \"{_sourceLayerName}\" in", _room);
		__ResetState();
		
		return _tilemap;
	};
	
	#endregion
	#region Screenshotting
	
	/// Takes a screenshot of the given room and returns it as a sprite. If specified, assigns the optional origin to the created sprite, filters the captured asset types by the given flags, and applies the optional scale.
	/// The [.Part()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#part) method can be used to define a (left/top/width/height) part of the room to capture.
	/// 
	/// @param {Asset.GMRoom} room The room to take a screenshot of.
	/// @param {Real} xOrigin The x origin of the created sprite. [Default: `State.XOrigin` if set, or `ROOMLOADER_DEFAULT_XORIGIN`]
	/// @param {Real} yOrigin The y origin of the created sprite. [Default: `State.YOrigin` if set, or `ROOMLOADER_DEFAULT_YORIGIN`]
	/// @param {Real} flags The flags (`ROOMLOADER_FLAG_<NAME>`) used to filter which asset types are captured. [Default: `State.Flags` if set, or `ROOMLOADER_DEFAULT_FLAGS`]
	/// @param {Real} xScale The horizontal scale to create the sprite at. [Default: `State.XScale` if set, or `1`]
	/// @param {Real} yScale The vertical scale to create the sprite at. [Default: `State.YScale` if set, or `1`]
	/// 
	/// @returns {Id.Sprite}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/screenshotting#screenshotsprite
	static ScreenshotSprite = function(_room, _xOrigin = __xOrigin, _yOrigin = __yOrigin, _flags = __flags, _xScale = __xScale, _yScale = __yScale) {
		/*@ignore*/ static _methodName = "ScreenshotSprite";
		
		var _data = __GetData(_room, _methodName, "take a sprite screenshot of");
		
		__ROOMLOADER_BENCH_START;
		var _sprite = _data.__ScreenshotSprite(__left, __top, __width, __height, _xOrigin, _yOrigin, _xScale, _yScale, _flags);
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, "Screenshotted", _room);
		__ResetState();
		
		return _sprite;
	};
	
	/// Takes a screenshot of the given room and returns it as a surface. If specified, filters the captured asset types by the given flags and scales the output surface.
	/// The [.Part()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#part) method can be used to define a (left/top/width/height) part of the room to capture.
	/// 
	/// @param {Asset.GMRoom} room The room to take a screenshot of.
	/// @param {Real} flags The flags (`ROOMLOADER_FLAG_<NAME>`) used to filter which asset types are captured. [Default: `State.Flags` if set, or `ROOMLOADER_DEFAULT_FLAGS`]
	/// @param {Real} xScale The horizontal scale of the screenshot. [Default: `State.XScale` if set, or `1`]
	/// @param {Real} yScale The vertical scale of the screenshot. [Default: `State.YScale` if set, or `1`]
	/// 
	/// @returns {Id.Surface}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/screenshotting#screenshotsurface
	static ScreenshotSurface = function(_room, _flags = __flags, _xScale = __xScale, _yScale = __yScale) {
		/*@ignore*/ static _methodName = "ScreenshotSurface";
		
		var _data = __GetData(_room, _methodName, "take a surface screenshot of");
		
		__ROOMLOADER_BENCH_START;
		var _surface = _data.__ScreenshotSurface(__left, __top, __width, __height, _xScale, _yScale, _flags);
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, "Screenshotted", _room);
		__ResetState();
		
		return _surface;
	};
	
	/// Takes a screenshot of the given room and returns a `{buffer, width, height}` struct, where `buffer` is the buffer containing image data, `width` is the width of the image and `height` is the height of the image.
	/// If specified, filters the captured asset types by the given flags and scales the output buffer.
	/// The [.Part()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#part) method can be used to define a (left/top/width/height) part of the room to capture.
	/// 
	/// @param {Asset.GMRoom} room The room to take a screenshot of.
	/// @param {Real} flags The flags (`ROOMLOADER_FLAG_<NAME>`) used to filter which asset types are captured. [Default: `State.Flags` if set, or `ROOMLOADER_DEFAULT_FLAGS`]
	/// @param {Real} xScale The horizontal scale of the screenshot. [Default: `State.XScale` if set, or `1`]
	/// @param {Real} yScale The vertical scale of the screenshot. [Default: `State.YScale` if set, or `1`]
	/// 
	/// @returns {Struct}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/screenshotting#screenshotbuffer
	static ScreenshotBuffer = function(_room, _flags = __flags, _xScale = __xScale, _yScale = __yScale) {
		/*@ignore*/ static _methodName = "ScreenshotBuffer";
		
		var _data = __GetData(_room, _methodName, "take a buffer screenshot of");
		
		__ROOMLOADER_BENCH_START;
		var _buffer = _data.__ScreenshotBuffer(__left, __top, __width, __height, _xScale, _yScale, _flags);
		__RoomLoaderLogMethodTimed(__messagePrefix, _methodName, "Screenshotted", _room);
		__ResetState();
		
		return _buffer;
	};
	
	#endregion
	
	#region State: Origin
	
	/// Sets the X Origin to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @param {Real} xOrigin The X Origin to use in the next load/screenshot call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#xorigin
	static XOrigin = function(_xOrigin) {
		__xOrigin = _xOrigin;
		
		return self;
	};
	
	/// Sets the Y Origin to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @param {Real} yOrigin The Y Origin to use in the next load/screenshot call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#yorigin
	static YOrigin = function(_yOrigin) {
		__yOrigin = _yOrigin;
		
		return self;
	};
	
	/// Sets the X and Y Origins to use in the next load/screenshot call.
	/// Both reset automatically right after.
	/// 
	/// @param {Real} xOrigin The X Origin to use in the next load/screenshot call.
	/// @param {Real} yOrigin The Y Origin to use in the next load/screenshot call. [Default: `xOrigin`]
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#origin-1
	static Origin = function(_xOrigin, _yOrigin = _xOrigin) {
		__xOrigin = _xOrigin;
		__yOrigin = _yOrigin;
		
		return self;
	};
	
	/// Sets a Top-Left Origin (x: `0`, y: `0`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static TopLeft = function() {
		__xOrigin = 0;
		__yOrigin = 0;
		
		return self;
	};
	
	/// Sets a Top-Center Origin (x: `0.5`, y: `0`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static TopCenter = function() {
		__xOrigin = 0.5;
		__yOrigin = 0;
		
		return self;
	};
	
	/// Sets a Top-Right Origin (x: `1`, y: `0`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static TopRight = function() {
		__xOrigin = 1;
		__yOrigin = 0;
		
		return self;
	};
	
	/// Sets a Middle-Left Origin (x: `0`, y: `0.5`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static MiddleLeft = function() {
		__xOrigin = 0;
		__yOrigin = 0.5;
		
		return self;
	};
	
	/// Sets a Middle-Center Origin (x: `0.5`, y: `0.5`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static MiddleCenter = function() {
		__xOrigin = 0.5;
		__yOrigin = 0.5;
		
		return self;
	};
	
	/// Sets a Middle-Right Origin (x: `1`, y: `0.5`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static MiddleRight = function() {
		__xOrigin = 1;
		__yOrigin = 0.5;
		
		return self;
	};
	
	/// Sets a Bottom-Left Origin (x: `0`, y: `1`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static BottomLeft = function() {
		__xOrigin = 0;
		__yOrigin = 1;
		
		return self;
	};
	
	/// Sets a Bottom-Center Origin (x: `0.5`, y: `1`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static BottomCenter = function() {
		__xOrigin = 0.5;
		__yOrigin = 1;
		
		return self;
	};
	
	/// Sets a Bottom-Right Origin (x: `1`, y: `1`) to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#presets
	static BottomRight = function() {
		__xOrigin = 1;
		__yOrigin = 1;
		
		return self;
	};
	
	#endregion
	#region State: Flags
	
	/// Sets the Flags to use in the next load/screenshot call.
	/// Resets automatically right after.
	/// 
	/// @param {Real} flags The flags (`ROOMLOADER_FLAG_<NAME>`) used to filter which asset types are loaded or screenshotted.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#flags-1
	static Flags = function(_flags) {
		__ResetStateFlags();
		__flags = _flags;
		
		return self;
	};
	
	/// Adds Instances (`ROOMLOADER_FLAG_INSTANCES`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_INSTANCES`.
	/// Further calls add `ROOMLOADER_FLAG_INSTANCES` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Instances = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_INSTANCES;
		
		return self;
	};
	
	/// Adds Tilemaps (`ROOMLOADER_FLAG_TILEMAPS`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_TILEMAPS`.
	/// Further calls add `ROOMLOADER_FLAG_TILEMAPS` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Tilemaps = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_TILEMAPS;
		
		return self;
	};
	
	/// Adds Sprites (`ROOMLOADER_FLAG_SPRITES`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_SPRITES`.
	/// Further calls add `ROOMLOADER_FLAG_SPRITES` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Sprites = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_SPRITES;
		
		return self;
	};
	
	/// Adds Sequences (`ROOMLOADER_FLAG_SEQUENCES`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_SEQUENCES`.
	/// Further calls add `ROOMLOADER_FLAG_SEQUENCES` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Sequences = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_SEQUENCES;
		
		return self;
	};
	
	/// Adds Particle Systems (`ROOMLOADER_FLAG_PARTICLES`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_PARTICLES`.
	/// Further calls add `ROOMLOADER_FLAG_PARTICLES` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Particles = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_PARTICLES;
		
		return self;
	};
	
	/// Adds Texts (`ROOMLOADER_FLAG_TEXTS`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_TEXTS`.
	/// Further calls add `ROOMLOADER_FLAG_TEXTS` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Texts = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_TEXTS;
		
		return self;
	};
	
	/// Adds Backgrounds (`ROOMLOADER_FLAG_BACKGROUNDS`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_BACKGROUNDS`.
	/// Further calls add `ROOMLOADER_FLAG_BACKGROUNDS` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Backgrounds = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_BACKGROUNDS;
		
		return self;
	};
	
	/// Adds Effects (`ROOMLOADER_FLAG_EFFECTS`) to the Flags used in the next load/screenshot call.
	/// First call before load/screenshot resets `State.Flags` to only `ROOMLOADER_FLAG_EFFECTS`.
	/// Further calls add `ROOMLOADER_FLAG_EFFECTS` to the existing `State.Flags`.
	/// Resets automatically right after.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#builder
	static Effects = function() {
		__ResetStateFlags();
		__flags |= ROOMLOADER_FLAG_EFFECTS;
		
		return self;
	};
	
	#endregion
	#region State: Transformation
	
	/// Horizontally scales the next load/screenshot call by setting the XScale State.
	/// Resets automatically right after.
	/// 
	/// @param {Real} xScale The horizontal scale to use in the next load/screenshot call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#xscale
	static XScale = function(_xScale) {
		__xScale = _xScale;
		
		return self;
	};
	
	/// Vertically scales the next load/screenshot call by setting the YScale State.
	/// Resets automatically right after.
	/// 
	/// @param {Real} yScale The vertical scale to use in the next load/screenshot call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#yscale
	static YScale = function(_yScale) {
		__yScale = _yScale;
		
		return self;
	};
	
	/// Scales the next load/screenshot call by setting XScale and YScale States.
	/// Both reset automatically right after.
	/// 
	/// @param {Real} xScale The horizontal scale to use in the next load/screenshot call.
	/// @param {Real} yScale The vertical scale to use in the next load/screenshot call. [Default: `xScale`]
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#scale
	static Scale = function(_xScale, _yScale = _xScale) {
		__xScale = _xScale;
		__yScale = _yScale;
		
		return self;
	};
	
	/// Mirrors the next load/screenshot call by setting the XScale State to `-1`.
	/// Resets automatically right after.
	/// 
	/// @param {Bool} mirror? Should the next load/screenshot be mirrored? [Default: `true`]
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#mirror
	static Mirror = function(_mirror = true) {
		if (_mirror) {
			__xScale = -1;
		}
		
		return self;
	};
	
	/// Flips the next load/screenshot call by setting the YScale State to `-1`.
	/// Resets automatically right after.
	/// 
	/// @param {Bool} flip? Should the next load/screenshot be flipped? [Default: `true`]
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#flip
	static Flip = function(_flip = true) {
		if (_flip) {
			__yScale = -1;
		}
		
		return self;
	};
	
	/// Rotates the next load by setting the Angle State.
	/// Resets automatically right after.
	/// 
	/// @param {Real} angle The angle to use in the next load call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#angle
	static Angle = function(_angle) {
		__angle = _angle;
		
		return self;
	};
	
	#endregion
	#region State: Miscellaneous
	
	/// Uses the given tileset in the next [.LoadTilemap()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadtilemap) call by setting the Tileset State.
	/// Resets automatically right after.
	/// 
	/// @param {Asset.GMTileset} tileset The tileset to use in the next [.LoadTilemap()](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadtilemap) call.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#tileset
	static Tileset = function(_tileset) {
		__tileset = _tileset;
		
		return self;
	};
	
	/// Defines a subsection of the room to capture in screenshots. Not related to Loading.
	/// Coordinates and dimensions are expressed as percentages of the full room size in `0-1` range.
	/// 
	/// @param {Real} left The horizontal offset (from `0` to `1`) from the left edge of the room to screenshot.
	/// @param {Real} top The vertical offset (from `0` to `1`) from the top edge of the room to screenshot.
	/// @param {Real} width The width (from `0` to `1`) of the portion of the room to screenshot.
	/// @param {Real} height The height (from `0` to `1`) of the portion of the room to screenshot.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state#part
	static Part = function(_left, _top, _width, _height) {
		__left = _left;
		__top = _top;
		__width = _width;
		__height = _height;
		
		return self;
	};
	
	#endregion
	
	#region Layer Name Filtering: Whitelist
	
	/// Adds all given layer names to the Whitelist layer filter.
	/// 
	/// @param {String} ...layerNames The layer names to whitelist. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerwhitelistadd
	static LayerWhitelistAdd = function() {
		var _i = 0; repeat (argument_count) {
			__layerWhitelist.__Add(argument[_i]);
			_i++;
		}
		
		return self;
	};
	
	/// Removes all given layer names from the Whitelist layer filter.
	/// 
	/// @param {String} ...layerNames The layer names to remove from whitelist. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerwhitelistremove
	static LayerWhitelistRemove = function() {
		var _i = 0; repeat (argument_count) {
			__layerWhitelist.__Remove(argument[_i]);
			_i++;
		}
		
		return self;
	};
	
	/// Sets the Whitelist layer filter to the given array of layer names.
	/// 
	/// @param {Array<String>} layerNames An array of layer names to whitelist.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerwhitelistset
	static LayerWhitelistSet = function(_layerNames) {
		__layerWhitelist.__Set(_layerNames);
		
		return self;
	};
	
	/// Resets the Whitelist layer filter.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerwhitelistreset
	static LayerWhitelistReset = function() {
		__layerWhitelist.__Reset();
		
		return self;
	};
	
	/// Returns an array of whitelisted layer names.
	/// 
	/// @returns {Array<String>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerwhitelistget
	static LayerWhitelistGet = function() {
		return __layerWhitelist.__Get();
	};
	
	#endregion
	#region Layer Name Filtering: Blacklist
	
	/// Adds all given layer names to the Blacklist layer filter.
	/// 
	/// @param {String} ...layerNames The layer names to blacklist. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerblacklistadd
	static LayerBlacklistAdd = function() {
		var _i = 0; repeat (argument_count) {
			__layerBlacklist.__Add(argument[_i]);
			_i++;
		}
		
		return self;
	};
	
	/// Removes all given layer names from the Blacklist layer filter.
	/// 
	/// @param {String} ...layerNames The layer names to remove from blacklist. Supports any amount of arguments.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerblacklistremove
	static LayerBlacklistRemove = function() {
		var _i = 0; repeat (argument_count) {
			__layerBlacklist.__Remove(argument[_i]);
			_i++;
		}
		
		return self;
	};
	
	/// Sets the Blacklist layer filter to the given array of layer names.
	/// 
	/// @param {Array<String>} layerNames An array of layer names to blacklist.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerblacklistset
	static LayerBlacklistSet = function(_layerNames) {
		__layerBlacklist.__Set(_layerNames);
		
		return self;
	};
	
	/// Resets the Blacklist layer filter.
	/// 
	/// @returns {Struct.RoomLoader}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerblacklistreset
	static LayerBlacklistReset = function() {
		__layerBlacklist.__Reset();
		
		return self;
	};
	
	/// Returns an array of blacklisted layer names.
	/// 
	/// @returns {Array<String>}
	/// @self RoomLoader
	/// @url https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering#layerblacklistget
	static LayerBlacklistGet = function() {
		return __layerBlacklist.__Get();
	};
	
	#endregion
	
	#region __private
	
	/*@ignore*/ static __messagePrefix = "RoomLoader";
	/*@ignore*/ static __data = new __RoomLoaderDataCore();
	/*@ignore*/ static __benchTime = undefined;
	
	/*@ignore*/ static __allRooms = asset_get_ids(asset_room);
	/*@ignore*/ static __layerWhitelist = new __RoomLoaderLayerFilter("Whitelist", true);
	/*@ignore*/ static __layerBlacklist = new __RoomLoaderLayerFilter("Blacklist", false);
	/*@ignore*/ static __payload = undefined;
	/*@ignore*/ static __debugView = new __RoomLoaderDebugView();
	
	/*@ignore*/ static __xOrigin = ROOMLOADER_DEFAULT_XORIGIN;
	/*@ignore*/ static __yOrigin = ROOMLOADER_DEFAULT_YORIGIN;
	/*@ignore*/ static __flags = ROOMLOADER_DEFAULT_FLAGS;
	/*@ignore*/ static __flagsAreDefault = true;
	/*@ignore*/ static __xScale = 1;
	/*@ignore*/ static __yScale = 1;
	/*@ignore*/ static __angle = 0;
	/*@ignore*/ static __tileset = undefined;
	/*@ignore*/ static __left = 0;
	/*@ignore*/ static __top = 0;
	/*@ignore*/ static __width = 1;
	/*@ignore*/ static __height = 1;
	
	/// @ignore
	static __ResetState = function() {
		__xOrigin = ROOMLOADER_DEFAULT_XORIGIN;
		__yOrigin = ROOMLOADER_DEFAULT_YORIGIN;
		__flags = ROOMLOADER_DEFAULT_FLAGS;
		__flagsAreDefault = true;
		__xScale = 1;
		__yScale = 1;
		__angle = 0;
		__tileset = undefined;
		__left = 0;
		__top = 0;
		__width = 1;
		__height = 1;
	};
	
	/// @ignore
	static __ResetStateFlags = function() {
		if (__flagsAreDefault) {
			__flags = ROOMLOADER_FLAG_NONE;
			__flagsAreDefault = false;
		}
	};
	
	/// @ignore
	static __GetData = function(_room, _methodName, _nonRoomMessage) {
		__RoomLoaderCatchNonRoom(__messagePrefix, _methodName, _room, _nonRoomMessage);
		return __data.__Get(_room, _methodName);
	};
	
	/// @ignore
	static __LayerFailedFilters = function(_name) {
		var _match = ((__layerWhitelist.__check(_name)) and (not __layerBlacklist.__check(_name)));
		return (not _match);
	};
	
	#endregion
}
