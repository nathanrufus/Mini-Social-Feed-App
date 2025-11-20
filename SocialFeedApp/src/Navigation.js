import {__jacJsx, __jacSpawn} from "@jac-client/utils";
import { Link, useNavigate, jacLogout, jacIsLoggedIn } from "@jac-client/utils";
function Navigation() {
  let isLoggedIn = jacIsLoggedIn();
  let navigate = useNavigate();
  function handleLogout(e) {
    e.preventDefault();
    jacLogout();
    navigate("/login");
  }
  return __jacJsx("nav", {"style": {"padding": "12px 24px", "background": "#3b82f6", "color": "#ffffff", "display": "flex", "justifyContent": "space-between", "alignItems": "center"}}, [__jacJsx("div", {"style": {"fontWeight": "600"}}, ["SocialFeed"]), isLoggedIn ? __jacJsx("div", {"style": {"display": "flex", "gap": "16px"}}, [__jacJsx(Link, {"to": "/feed", "style": {"color": "#fff", "textDecoration": "none"}}, ["Feed"]), __jacJsx(Link, {"to": "/myposts", "style": {"color": "#fff", "textDecoration": "none"}}, ["My Posts"]), __jacJsx("button", {"onClick": handleLogout, "style": {"background": "none", "color": "#fff", "border": "1px solid #fff", "padding": "4px 10px", "borderRadius": "4px", "cursor": "pointer"}}, ["Logout"])]) : __jacJsx("div", {"style": {"display": "flex", "gap": "16px"}}, [__jacJsx(Link, {"to": "/login", "style": {"color": "#fff", "textDecoration": "none"}}, ["Login"]), __jacJsx(Link, {"to": "/signup", "style": {"color": "#fff", "textDecoration": "none"}}, ["Sign Up"])])]);
}
export { Navigation };
