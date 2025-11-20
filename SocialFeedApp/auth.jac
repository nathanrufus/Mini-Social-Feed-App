cl import from react { useState }
cl import from "@jac-client/utils" {
    jacLogin,
    useNavigate,
    Link,
    jacSignup
}

cl def LoginPage() -> any {
    let [username, setUsername] = useState("");
    let [password, setPassword] = useState("");
    let [error, setError] = useState("");
    let navigate = useNavigate();

    async def handleLogin(e: any) -> None {
        e.preventDefault();
        setError("");

        if not username or not password {
            setError("Please fill in all fields");
            return;
        }

        let ok = await jacLogin(username, password);

        if ok {
            navigate("/feed");
        } else {
            setError("Invalid username or password");
        }
    }

    return <div
        style={{
            "minHeight": "calc(100vh - 48px)",
            "display": "flex",
            "justifyContent": "center",
            "alignItems": "center",
            "background": "#f5f5f5"
        }}
    >
        <div
            style={{
                "background": "#fff",
                "padding": "30px",
                "borderRadius": "8px",
                "boxShadow": "0 2px 4px rgba(0,0,0,0.1)",
                "width": "300px"
            }}
        >
            <h2 style={{ "marginBottom": "20px" }}>Login</h2>

            <form onSubmit={handleLogin}>
                <input
                    type="text"
                    value={username}
                    onChange={lambda e: any -> None { setUsername(e.target.value); }}
                    placeholder="Username"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "marginBottom": "10px",
                        "border": "1px solid #ddd",
                        "borderRadius": "4px"
                    }}
                />

                <input
                    type="password"
                    value={password}
                    onChange={lambda e: any -> None { setPassword(e.target.value); }}
                    placeholder="Password"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "marginBottom": "10px",
                        "border": "1px solid #ddd",
                        "borderRadius": "4px"
                    }}
                />

                {error and (
                    <div style={{
                        "color": "#dc2626",
                        "fontSize": "14px",
                        "marginBottom": "10px"
                    }}>
                        {error}
                    </div>
                )}

                <button
                    type="submit"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "background": "#3b82f6",
                        "color": "#fff",
                        "border": "none",
                        "borderRadius": "4px",
                        "cursor": "pointer",
                        "fontWeight": "600"
                    }}
                >
                    Login
                </button>
            </form>

            <p style={{
                "textAlign": "center",
                "marginTop": "12px",
                "fontSize": "14px"
            }}>
                Don’t have an account? <Link to="/signup">Sign Up</Link>
            </p>
        </div>
    </div>;
}

cl def SignupPage() -> any {
    let [username, setUsername] = useState("");
    let [password, setPassword] = useState("");
    let [error, setError] = useState("");
    let navigate = useNavigate();

    async def handleSignup(e: any) -> None {
        e.preventDefault();
        setError("");

        if not username or not password {
            setError("Please fill in all fields");
            return;
        }

        let result = await jacSignup(username, password);

        if result["success"] {
            navigate("/login");
        } else {
            setError(result["error"] or "Signup failed");
        }
    }

    return <div
        style={{
            "minHeight": "calc(100vh - 48px)",
            "display": "flex",
            "justifyContent": "center",
            "alignItems": "center",
            "background": "#f5f5f5"
        }}
    >
        <div
            style={{
                "background": "#fff",
                "padding": "30px",
                "borderRadius": "8px",
                "boxShadow": "0 2px 4px rgba(0,0,0,0.1)",
                "width": "300px"
            }}
        >
            <h2 style={{ "marginBottom": "20px" }}>Sign Up</h2>

            <form onSubmit={handleSignup}>
                <input
                    type="text"
                    value={username}
                    onChange={lambda e: any -> None { setUsername(e.target.value); }}
                    placeholder="Username"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "marginBottom": "10px",
                        "border": "1px solid #ddd",
                        "borderRadius": "4px"
                    }}
                />

                <input
                    type="password"
                    value={password}
                    onChange={lambda e: any -> None { setPassword(e.target.value); }}
                    placeholder="Password"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "marginBottom": "10px",
                        "border": "1px solid #ddd",
                        "borderRadius": "4px"
                    }}
                />

                {error and (
                    <div style={{
                        "color": "#dc2626",
                        "fontSize": "14px",
                        "marginBottom": "10px"
                    }}>
                        {error}
                    </div>
                )}

                <button
                    type="submit"
                    style={{
                        "width": "100%",
                        "padding": "8px",
                        "background": "#3b82f6",
                        "color": "#fff",
                        "border": "none",
                        "borderRadius": "4px",
                        "cursor": "pointer",
                        "fontWeight": "600"
                    }}
                >
                    Sign Up
                </button>
            </form>

            <p style={{
                "textAlign": "center",
                "marginTop": "12px",
                "fontSize": "14px"
            }}>
                Already have an account? <Link to="/login">Login</Link>
            </p>
        </div>
    </div>;
}
