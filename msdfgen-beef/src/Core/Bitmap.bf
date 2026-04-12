using System;

namespace msdfgen
{
	public enum YAxisOrientation : int32
	{
		Y_UPWARD,
		Y_DOWNWARD
	}

	public struct Bitmap<T, N> : IDisposable where N : const int
	{
		public T* Pixels;
		public int32 Width, Height;
		public YAxisOrientation YOrientation;

		public this() => this = default;

		public this(int32 width, int32 height, YAxisOrientation yOrientation = .Y_UPWARD)
		{
			Width = width;
			Height = height;
			YOrientation = yOrientation;

			Pixels = new T[N * Width * Height]*;
		}

		public void Dispose()
		{
			delete (void*)Pixels;
		}
	}
}
