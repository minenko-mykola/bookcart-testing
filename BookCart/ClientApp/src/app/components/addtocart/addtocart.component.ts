import {
  ChangeDetectionStrategy,
  Component,
  inject,
  Input,
} from "@angular/core";
import { MatButton } from "@angular/material/button";
import { MatIcon } from "@angular/material/icon";
import { Store } from "@ngrx/store";
import { addToCart } from "src/app/state/actions/cart.actions";
import { Router } from "@angular/router";
import { selectIsAuthenticated } from "../../state/selectors/auth.selectors";
import { take } from "rxjs";

@Component({
    selector: "app-addtocart",
    templateUrl: "./addtocart.component.html",
    styleUrls: ["./addtocart.component.scss"],
    changeDetection: ChangeDetectionStrategy.OnPush,
    imports: [MatButton, MatIcon]
})
export class AddtocartComponent {
  @Input()
  bookId: number;

  private readonly store = inject(Store);
  private readonly router = inject(Router);
  authState$ = this.store.select(selectIsAuthenticated);
  
  // Update : now adding to cart requires authentication
  addBookToCart() {
    this.authState$.pipe(take(1)).subscribe(isAuthenticated => {
      if (isAuthenticated) {
        this.store.dispatch(addToCart({ bookId: this.bookId }));
      } else {
        this.router.navigate(['/login']);
      }
    });
  }
}
