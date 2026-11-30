package foxlite.math;

abstract EulerOrder(Int) from Int to Int {
	/**
		Roll -> Yaw -> Pitch

		This is the default rotation order for objects
	**/
	public inline static final ZYX = 0;

	/**
		Roll -> Pitch -> Yaw

		This is the rotation order for cameras, respects XY view rotation
	**/
	public inline static final ZXY = 1;
}