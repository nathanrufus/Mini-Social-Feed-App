cl import from "@jac-client/utils" {
    Link,
    useNavigate,
    jacLogout,
    jacIsLoggedIn
}

cl def Navigation() -> any {
    let isLoggedIn = jacIsLoggedIn();
    let navigate = useNavigate();

    def handleLogout(e: any) -> None {
        e.preventDefault();
        jacLogout();
        navigate("/login");
    }

    return <nav
        style={{
            "padding": "12px 24px",
            "background": "#3b82f6",
            "color": "#ffffff",
            "display": "flex",
            "justifyContent": "space-between",
            "alignItems": "center"
        }}
    >
        <div style={{ "fontWeight": "600" }}>
            SocialFeed
        </div>

        {(
            <div style={{ "display": "flex", "gap": "16px" }}>
                <Link to="/feed" style={{ "color": "#fff", "textDecoration": "none" }}>
                    Feed
                </Link>

                <Link to="/myposts" style={{ "color": "#fff", "textDecoration": "none" }}>
                    My Posts
                </Link>

                <button
                    onClick={handleLogout}
                    style={{
                        "background": "none",
                        "color": "#fff",
                        "border": "1px solid #fff",
                        "padding": "4px 10px",
                        "borderRadius": "4px",
                        "cursor": "pointer"
                    }}
                >
                    Logout
                </button>
            </div>
        ) if isLoggedIn else (
            <div style={{ "display": "flex", "gap": "16px" }}>
                <Link to="/login" style={{ "color": "#fff", "textDecoration": "none" }}>
                    Login
                </Link>

                <Link to="/signup" style={{ "color": "#fff", "textDecoration": "none" }}>
                    Sign Up
                </Link>
            </div>
        )}
    </nav>;
}
