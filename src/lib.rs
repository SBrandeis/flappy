use winit::application::ApplicationHandler;
use winit::event::{KeyEvent, WindowEvent};
use winit::event_loop::{ActiveEventLoop, ControlFlow, EventLoop};
use winit::keyboard::PhysicalKey;
use winit::window::{Window, WindowId};

mod app;
use app::App;
mod camera;
mod texture;

pub fn run() -> () {
    let event_loop = EventLoop::with_user_event()
        .build()
        .expect("Failed to create the event loop");
    event_loop.set_control_flow(ControlFlow::Wait);

    let mut app = App::default();

    event_loop
        .run_app(&mut app)
        .expect("Failed to run the application");
}
